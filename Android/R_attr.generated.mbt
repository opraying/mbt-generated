///|
/// Docs: <https://developer.android.com/reference/android/R.attr>
/// java: android.R$attr
pub struct R_attr(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_attr with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_attr with fn from_jobject(obj) {
  R_attr(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_attr with fn static_class_name() {
  Some(b"android/R$attr")
}

///|
pub impl Eq for R_attr with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_attr with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_attr with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_attr with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_attr with Eq::{equal, not_equal}

///|
pub extend R_attr with Hash::{hash_combine, hash}

///|
pub extend R_attr with Show::{output, to_string}

///|
pub impl @debug.Debug for R_attr with fn to_repr(self) {
  @debug.Repr::opaque_("R_attr", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_attr with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_attr {
  fn as_r_attr(Self) -> R_attr
}

///|
pub impl IsR_attr for R_attr with fn as_r_attr(self) {
  self
}

///|
pub extend R_attr with IsR_attr::{as_r_attr}

///|
pub impl @JavaLang.IsObject for R_attr with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_attr with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#absListViewStyle>
pub const R_attr_absListViewStyle : Int32 = 16842858

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityDataSensitive>
pub const R_attr_accessibilityDataSensitive : Int32 = 16844407

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityEventTypes>
pub const R_attr_accessibilityEventTypes : Int32 = 16843648

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityFeedbackType>
pub const R_attr_accessibilityFeedbackType : Int32 = 16843650

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityFlags>
pub const R_attr_accessibilityFlags : Int32 = 16843652

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityHeading>
pub const R_attr_accessibilityHeading : Int32 = 16844160

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityLiveRegion>
pub const R_attr_accessibilityLiveRegion : Int32 = 16843758

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityPaneTitle>
pub const R_attr_accessibilityPaneTitle : Int32 = 16844156

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityTraversalAfter>
pub const R_attr_accessibilityTraversalAfter : Int32 = 16843986

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#accessibilityTraversalBefore>
pub const R_attr_accessibilityTraversalBefore : Int32 = 16843985

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#accountPreferences>
pub const R_attr_accountPreferences : Int32 = 16843423

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#accountType>
pub const R_attr_accountType : Int32 = 16843407

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#action>
pub const R_attr_action : Int32 = 16842797

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarDivider>
pub const R_attr_actionBarDivider : Int32 = 16843675

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarItemBackground>
pub const R_attr_actionBarItemBackground : Int32 = 16843676

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarPopupTheme>
pub const R_attr_actionBarPopupTheme : Int32 = 16843917

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarSize>
pub const R_attr_actionBarSize : Int32 = 16843499

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarSplitStyle>
pub const R_attr_actionBarSplitStyle : Int32 = 16843656

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarStyle>
pub const R_attr_actionBarStyle : Int32 = 16843470

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarTabBarStyle>
pub const R_attr_actionBarTabBarStyle : Int32 = 16843508

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarTabStyle>
pub const R_attr_actionBarTabStyle : Int32 = 16843507

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarTabTextStyle>
pub const R_attr_actionBarTabTextStyle : Int32 = 16843509

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarTheme>
pub const R_attr_actionBarTheme : Int32 = 16843825

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionBarWidgetTheme>
pub const R_attr_actionBarWidgetTheme : Int32 = 16843671

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionButtonStyle>
pub const R_attr_actionButtonStyle : Int32 = 16843480

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionDropDownStyle>
pub const R_attr_actionDropDownStyle : Int32 = 16843479

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionLayout>
pub const R_attr_actionLayout : Int32 = 16843515

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionMenuTextAppearance>
pub const R_attr_actionMenuTextAppearance : Int32 = 16843616

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionMenuTextColor>
pub const R_attr_actionMenuTextColor : Int32 = 16843617

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeBackground>
pub const R_attr_actionModeBackground : Int32 = 16843483

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeCloseButtonStyle>
pub const R_attr_actionModeCloseButtonStyle : Int32 = 16843511

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeCloseDrawable>
pub const R_attr_actionModeCloseDrawable : Int32 = 16843484

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeCopyDrawable>
pub const R_attr_actionModeCopyDrawable : Int32 = 16843538

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeCutDrawable>
pub const R_attr_actionModeCutDrawable : Int32 = 16843537

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeFindDrawable>
pub const R_attr_actionModeFindDrawable : Int32 = 16843898

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionModePasteDrawable>
pub const R_attr_actionModePasteDrawable : Int32 = 16843539

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeSelectAllDrawable>
pub const R_attr_actionModeSelectAllDrawable : Int32 = 16843646

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeShareDrawable>
pub const R_attr_actionModeShareDrawable : Int32 = 16843897

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeSplitBackground>
pub const R_attr_actionModeSplitBackground : Int32 = 16843677

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeStyle>
pub const R_attr_actionModeStyle : Int32 = 16843668

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionModeWebSearchDrawable>
pub const R_attr_actionModeWebSearchDrawable : Int32 = 16843899

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionOverflowButtonStyle>
pub const R_attr_actionOverflowButtonStyle : Int32 = 16843510

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionOverflowMenuStyle>
pub const R_attr_actionOverflowMenuStyle : Int32 = 16843844

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionProviderClass>
pub const R_attr_actionProviderClass : Int32 = 16843657

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#actionViewClass>
pub const R_attr_actionViewClass : Int32 = 16843516

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#activatedBackgroundIndicator>
pub const R_attr_activatedBackgroundIndicator : Int32 = 16843517

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#activityCloseEnterAnimation>
pub const R_attr_activityCloseEnterAnimation : Int32 = 16842938

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#activityCloseExitAnimation>
pub const R_attr_activityCloseExitAnimation : Int32 = 16842939

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#activityOpenEnterAnimation>
pub const R_attr_activityOpenEnterAnimation : Int32 = 16842936

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#activityOpenExitAnimation>
pub const R_attr_activityOpenExitAnimation : Int32 = 16842937

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#addPrintersActivity>
pub const R_attr_addPrintersActivity : Int32 = 16843750

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#addStatesFromChildren>
pub const R_attr_addStatesFromChildren : Int32 = 16842992

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#adjustViewBounds>
pub const R_attr_adjustViewBounds : Int32 = 16843038

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#advancedPrintOptionsActivity>
pub const R_attr_advancedPrintOptionsActivity : Int32 = 16843761

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#alertDialogIcon>
pub const R_attr_alertDialogIcon : Int32 = 16843605

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#alertDialogStyle>
pub const R_attr_alertDialogStyle : Int32 = 16842845

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#alertDialogTheme>
pub const R_attr_alertDialogTheme : Int32 = 16843529

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#alignmentMode>
pub const R_attr_alignmentMode : Int32 = 16843642

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allContactsName>
pub const R_attr_allContactsName : Int32 = 16843468

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allow>
pub const R_attr_allow : Int32 = 16844430

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowAudioPlaybackCapture>
pub const R_attr_allowAudioPlaybackCapture : Int32 = 16844289

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowBackup>
pub const R_attr_allowBackup : Int32 = 16843392

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowClearUserData>
pub const R_attr_allowClearUserData : Int32 = 16842757

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowClickWhenDisabled>
pub const R_attr_allowClickWhenDisabled : Int32 = 16844312

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowCrossUidActivitySwitchFromBelow>
pub const R_attr_allowCrossUidActivitySwitchFromBelow : Int32 = 16844449

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowEmbedded>
pub const R_attr_allowEmbedded : Int32 = 16843765

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowGameAngleDriver>
pub const R_attr_allowGameAngleDriver : Int32 = 16844376

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowGameDownscaling>
pub const R_attr_allowGameDownscaling : Int32 = 16844377

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowGameFpsOverride>
pub const R_attr_allowGameFpsOverride : Int32 = 16844378

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowNativeHeapPointerTagging>
pub const R_attr_allowNativeHeapPointerTagging : Int32 = 16844306

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowParallelSyncs>
pub const R_attr_allowParallelSyncs : Int32 = 16843570

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowSharedIsolatedProcess>
pub const R_attr_allowSharedIsolatedProcess : Int32 = 16844413

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowSingleTap>
pub const R_attr_allowSingleTap : Int32 = 16843353

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowTaskReparenting>
pub const R_attr_allowTaskReparenting : Int32 = 16843268

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowUndo>
pub const R_attr_allowUndo : Int32 = 16843999

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowUntrustedActivityEmbedding>
pub const R_attr_allowUntrustedActivityEmbedding : Int32 = 16844393

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#allowUpdateOwnership>
pub const R_attr_allowUpdateOwnership : Int32 = 16844416

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#alpha>
pub const R_attr_alpha : Int32 = 16843551

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#alphabeticModifiers>
pub const R_attr_alphabeticModifiers : Int32 = 16844110

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#alphabeticShortcut>
pub const R_attr_alphabeticShortcut : Int32 = 16843235

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#alwaysDrawnWithCache>
pub const R_attr_alwaysDrawnWithCache : Int32 = 16842991

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#alwaysRetainTaskState>
pub const R_attr_alwaysRetainTaskState : Int32 = 16843267

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#amPmBackgroundColor>
pub const R_attr_amPmBackgroundColor : Int32 = 16843941

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#amPmTextColor>
pub const R_attr_amPmTextColor : Int32 = 16843940

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#ambientShadowAlpha>
pub const R_attr_ambientShadowAlpha : Int32 = 16843966

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#angle>
pub const R_attr_angle : Int32 = 16843168

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#animateFirstView>
pub const R_attr_animateFirstView : Int32 = 16843477

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#animateLayoutChanges>
pub const R_attr_animateLayoutChanges : Int32 = 16843506

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#animateOnClick>
pub const R_attr_animateOnClick : Int32 = 16843356

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#animatedImageDrawable>
pub const R_attr_animatedImageDrawable : Int32 = 16844298

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#animation>
pub const R_attr_animation : Int32 = 16843213

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#animationCache>
pub const R_attr_animationCache : Int32 = 16842989

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#animationDuration>
pub const R_attr_animationDuration : Int32 = 16843026

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#animationOrder>
pub const R_attr_animationOrder : Int32 = 16843214

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#animationResolution>
pub const R_attr_animationResolution : Int32 = 16843546

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#antialias>
pub const R_attr_antialias : Int32 = 16843034

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#anyDensity>
pub const R_attr_anyDensity : Int32 = 16843372

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#apduServiceBanner>
pub const R_attr_apduServiceBanner : Int32 = 16843757

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#apiKey>
pub const R_attr_apiKey : Int32 = 16843281

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#appCategory>
pub const R_attr_appCategory : Int32 = 16844101

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#appComponentFactory>
pub const R_attr_appComponentFactory : Int32 = 16844154

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#attributionTags>
pub const R_attr_attributionTags : Int32 = 16844354

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#attributionsAreUserVisible>
pub const R_attr_attributionsAreUserVisible : Int32 = 16844363

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#author>
pub const R_attr_author : Int32 = 16843444

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#authorities>
pub const R_attr_authorities : Int32 = 16842776

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoAdvanceViewId>
pub const R_attr_autoAdvanceViewId : Int32 = 16843535

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoCompleteTextViewStyle>
pub const R_attr_autoCompleteTextViewStyle : Int32 = 16842859

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoHandwritingEnabled>
pub const R_attr_autoHandwritingEnabled : Int32 = 16844382

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoLink>
pub const R_attr_autoLink : Int32 = 16842928

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoMirrored>
pub const R_attr_autoMirrored : Int32 = 16843754

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoRemoveFromRecents>
pub const R_attr_autoRemoveFromRecents : Int32 = 16843847

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoRevokePermissions>
pub const R_attr_autoRevokePermissions : Int32 = 16844307

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoSizeMaxTextSize>
pub const R_attr_autoSizeMaxTextSize : Int32 = 16844102

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoSizeMinTextSize>
pub const R_attr_autoSizeMinTextSize : Int32 = 16844088

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoSizePresetSizes>
pub const R_attr_autoSizePresetSizes : Int32 = 16844087

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoSizeStepGranularity>
pub const R_attr_autoSizeStepGranularity : Int32 = 16844086

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoSizeTextType>
pub const R_attr_autoSizeTextType : Int32 = 16844085

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoStart>
pub const R_attr_autoStart : Int32 = 16843445

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoText>
pub const R_attr_autoText : Int32 = 16843114

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoTransact>
pub const R_attr_autoTransact : Int32 = 16844441

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoUrlDetect>
pub const R_attr_autoUrlDetect : Int32 = 16843404

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autoVerify>
pub const R_attr_autoVerify : Int32 = 16844014

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autofillHints>
pub const R_attr_autofillHints : Int32 = 16844118

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#autofilledHighlight>
pub const R_attr_autofilledHighlight : Int32 = 16844136

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#backdropColor>
pub const R_attr_backdropColor : Int32 = 16844402

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#background>
pub const R_attr_background : Int32 = 16842964

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#backgroundDimAmount>
pub const R_attr_backgroundDimAmount : Int32 = 16842802

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#backgroundDimEnabled>
pub const R_attr_backgroundDimEnabled : Int32 = 16843295

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#backgroundSplit>
pub const R_attr_backgroundSplit : Int32 = 16843659

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#backgroundStacked>
pub const R_attr_backgroundStacked : Int32 = 16843658

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#backgroundTint>
pub const R_attr_backgroundTint : Int32 = 16843883

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#backgroundTintMode>
pub const R_attr_backgroundTintMode : Int32 = 16843884

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#backupAgent>
pub const R_attr_backupAgent : Int32 = 16843391

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#backupInForeground>
pub const R_attr_backupInForeground : Int32 = 16844058

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#banner>
pub const R_attr_banner : Int32 = 16843762

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#baseline>
pub const R_attr_baseline : Int32 = 16843548

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#baselineAlignBottom>
pub const R_attr_baselineAlignBottom : Int32 = 16843042

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#baselineAligned>
pub const R_attr_baselineAligned : Int32 = 16843046

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#baselineAlignedChildIndex>
pub const R_attr_baselineAlignedChildIndex : Int32 = 16843047

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#bitmap>
pub const R_attr_bitmap : Int32 = 16844054

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#borderlessButtonStyle>
pub const R_attr_borderlessButtonStyle : Int32 = 16843563

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#bottom>
pub const R_attr_bottom : Int32 = 16843184

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#bottomBright>
pub const R_attr_bottomBright : Int32 = 16842957

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#bottomDark>
pub const R_attr_bottomDark : Int32 = 16842953

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#bottomLeftRadius>
pub const R_attr_bottomLeftRadius : Int32 = 16843179

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#bottomMedium>
pub const R_attr_bottomMedium : Int32 = 16842958

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#bottomOffset>
pub const R_attr_bottomOffset : Int32 = 16843351

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#bottomRightRadius>
pub const R_attr_bottomRightRadius : Int32 = 16843180

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#breadCrumbShortTitle>
pub const R_attr_breadCrumbShortTitle : Int32 = 16843524

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#breadCrumbTitle>
pub const R_attr_breadCrumbTitle : Int32 = 16843523

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#breakStrategy>
pub const R_attr_breakStrategy : Int32 = 16843997

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#bufferType>
pub const R_attr_bufferType : Int32 = 16843086

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#button>
pub const R_attr_button : Int32 = 16843015

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#buttonBarButtonStyle>
pub const R_attr_buttonBarButtonStyle : Int32 = 16843567

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#buttonBarNegativeButtonStyle>
pub const R_attr_buttonBarNegativeButtonStyle : Int32 = 16843915

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#buttonBarNeutralButtonStyle>
pub const R_attr_buttonBarNeutralButtonStyle : Int32 = 16843914

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#buttonBarPositiveButtonStyle>
pub const R_attr_buttonBarPositiveButtonStyle : Int32 = 16843913

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#buttonBarStyle>
pub const R_attr_buttonBarStyle : Int32 = 16843566

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#buttonCornerRadius>
pub const R_attr_buttonCornerRadius : Int32 = 16844149

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#buttonGravity>
pub const R_attr_buttonGravity : Int32 = 16844030

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#buttonStyle>
pub const R_attr_buttonStyle : Int32 = 16842824

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#buttonStyleInset>
pub const R_attr_buttonStyleInset : Int32 = 16842826

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#buttonStyleSmall>
pub const R_attr_buttonStyleSmall : Int32 = 16842825

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#buttonStyleToggle>
pub const R_attr_buttonStyleToggle : Int32 = 16842827

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#buttonTint>
pub const R_attr_buttonTint : Int32 = 16843887

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#buttonTintMode>
pub const R_attr_buttonTintMode : Int32 = 16843888

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#cacheColorHint>
pub const R_attr_cacheColorHint : Int32 = 16843009

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#calendarTextColor>
pub const R_attr_calendarTextColor : Int32 = 16843931

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#calendarViewShown>
pub const R_attr_calendarViewShown : Int32 = 16843596

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#calendarViewStyle>
pub const R_attr_calendarViewStyle : Int32 = 16843613

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#canControlMagnification>
pub const R_attr_canControlMagnification : Int32 = 16844039

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#canDisplayOnRemoteDevices>
pub const R_attr_canDisplayOnRemoteDevices : Int32 = 16844368

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#canPauseRecording>
pub const R_attr_canPauseRecording : Int32 = 16844314

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#canPerformGestures>
pub const R_attr_canPerformGestures : Int32 = 16844045

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#canRecord>
pub const R_attr_canRecord : Int32 = 16844060

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#canRequestEnhancedWebAccessibility>
pub const R_attr_canRequestEnhancedWebAccessibility : Int32 = 16843736

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#canRequestFilterKeyEvents>
pub const R_attr_canRequestFilterKeyEvents : Int32 = 16843737

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#canRequestFingerprintGestures>
pub const R_attr_canRequestFingerprintGestures : Int32 = 16844109

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#canRequestTouchExplorationMode>
pub const R_attr_canRequestTouchExplorationMode : Int32 = 16843735

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#canRetrieveWindowContent>
pub const R_attr_canRetrieveWindowContent : Int32 = 16843653

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#canTakeScreenshot>
pub const R_attr_canTakeScreenshot : Int32 = 16844303

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#candidatesTextStyleSpans>
pub const R_attr_candidatesTextStyleSpans : Int32 = 16843312

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#cantSaveState>
pub const R_attr_cantSaveState : Int32 = 16844142

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#capability>
pub const R_attr_capability : Int32 = 16844423

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#capitalize>
pub const R_attr_capitalize : Int32 = 16843113

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#category>
pub const R_attr_category : Int32 = 16843752

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#centerBright>
pub const R_attr_centerBright : Int32 = 16842956

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#centerColor>
pub const R_attr_centerColor : Int32 = 16843275

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#centerDark>
pub const R_attr_centerDark : Int32 = 16842952

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#centerMedium>
pub const R_attr_centerMedium : Int32 = 16842959

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#centerX>
pub const R_attr_centerX : Int32 = 16843170

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#centerY>
pub const R_attr_centerY : Int32 = 16843171

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#certDigest>
pub const R_attr_certDigest : Int32 = 16844104

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#checkBoxPreferenceStyle>
pub const R_attr_checkBoxPreferenceStyle : Int32 = 16842895

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#checkMark>
pub const R_attr_checkMark : Int32 = 16843016

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#checkMarkTint>
pub const R_attr_checkMarkTint : Int32 = 16843943

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#checkMarkTintMode>
pub const R_attr_checkMarkTintMode : Int32 = 16843944

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#checkable>
pub const R_attr_checkable : Int32 = 16843237

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#checkableBehavior>
pub const R_attr_checkableBehavior : Int32 = 16843232

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#checkboxStyle>
pub const R_attr_checkboxStyle : Int32 = 16842860

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#checked>
pub const R_attr_checked : Int32 = 16843014

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#checkedButton>
pub const R_attr_checkedButton : Int32 = 16843080

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#checkedTextViewStyle>
pub const R_attr_checkedTextViewStyle : Int32 = 16843720

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#childDivider>
pub const R_attr_childDivider : Int32 = 16843025

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#childIndicator>
pub const R_attr_childIndicator : Int32 = 16843020

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#childIndicatorEnd>
pub const R_attr_childIndicatorEnd : Int32 = 16843732

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#childIndicatorLeft>
pub const R_attr_childIndicatorLeft : Int32 = 16843023

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#childIndicatorRight>
pub const R_attr_childIndicatorRight : Int32 = 16843024

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#childIndicatorStart>
pub const R_attr_childIndicatorStart : Int32 = 16843731

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#choiceMode>
pub const R_attr_choiceMode : Int32 = 16843051

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#classLoader>
pub const R_attr_classLoader : Int32 = 16844139

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#clearTaskOnLaunch>
pub const R_attr_clearTaskOnLaunch : Int32 = 16842773

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#clickable>
pub const R_attr_clickable : Int32 = 16842981

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#clipChildren>
pub const R_attr_clipChildren : Int32 = 16842986

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#clipOrientation>
pub const R_attr_clipOrientation : Int32 = 16843274

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#clipToOutline>
pub const R_attr_clipToOutline : Int32 = 16844328

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#clipToPadding>
pub const R_attr_clipToPadding : Int32 = 16842987

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#closeIcon>
pub const R_attr_closeIcon : Int32 = 16843905

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#codes>
pub const R_attr_codes : Int32 = 16843330

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#collapseColumns>
pub const R_attr_collapseColumns : Int32 = 16843083

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#collapseContentDescription>
pub const R_attr_collapseContentDescription : Int32 = 16843984

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#collapseIcon>
pub const R_attr_collapseIcon : Int32 = 16844031

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#color>
pub const R_attr_color : Int32 = 16843173

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorAccent>
pub const R_attr_colorAccent : Int32 = 16843829

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorActivatedHighlight>
pub const R_attr_colorActivatedHighlight : Int32 = 16843664

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorBackground>
pub const R_attr_colorBackground : Int32 = 16842801

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorBackgroundCacheHint>
pub const R_attr_colorBackgroundCacheHint : Int32 = 16843435

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorBackgroundFloating>
pub const R_attr_colorBackgroundFloating : Int32 = 16844002

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorButtonNormal>
pub const R_attr_colorButtonNormal : Int32 = 16843819

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorControlActivated>
pub const R_attr_colorControlActivated : Int32 = 16843818

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorControlHighlight>
pub const R_attr_colorControlHighlight : Int32 = 16843820

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorControlNormal>
pub const R_attr_colorControlNormal : Int32 = 16843817

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorEdgeEffect>
pub const R_attr_colorEdgeEffect : Int32 = 16843982

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorError>
pub const R_attr_colorError : Int32 = 16844099

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorFocusedHighlight>
pub const R_attr_colorFocusedHighlight : Int32 = 16843663

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorForeground>
pub const R_attr_colorForeground : Int32 = 16842800

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorForegroundInverse>
pub const R_attr_colorForegroundInverse : Int32 = 16843270

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorLongPressedHighlight>
pub const R_attr_colorLongPressedHighlight : Int32 = 16843662

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorMode>
pub const R_attr_colorMode : Int32 = 16844106

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorMultiSelectHighlight>
pub const R_attr_colorMultiSelectHighlight : Int32 = 16843665

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorPressedHighlight>
pub const R_attr_colorPressedHighlight : Int32 = 16843661

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorPrimary>
pub const R_attr_colorPrimary : Int32 = 16843827

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorPrimaryDark>
pub const R_attr_colorPrimaryDark : Int32 = 16843828

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#colorSecondary>
pub const R_attr_colorSecondary : Int32 = 16844080

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#columnCount>
pub const R_attr_columnCount : Int32 = 16843639

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#columnDelay>
pub const R_attr_columnDelay : Int32 = 16843215

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#columnOrderPreserved>
pub const R_attr_columnOrderPreserved : Int32 = 16843640

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#columnWidth>
pub const R_attr_columnWidth : Int32 = 16843031

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#commitIcon>
pub const R_attr_commitIcon : Int32 = 16843909

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#compatibleWidthLimitDp>
pub const R_attr_compatibleWidthLimitDp : Int32 = 16843621

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#completionHint>
pub const R_attr_completionHint : Int32 = 16843122

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#completionHintView>
pub const R_attr_completionHintView : Int32 = 16843123

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#completionThreshold>
pub const R_attr_completionThreshold : Int32 = 16843124

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#configChanges>
pub const R_attr_configChanges : Int32 = 16842783

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#configure>
pub const R_attr_configure : Int32 = 16843357

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#constantSize>
pub const R_attr_constantSize : Int32 = 16843158

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#content>
pub const R_attr_content : Int32 = 16843355

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contentAgeHint>
pub const R_attr_contentAgeHint : Int32 = 16843961

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contentAuthority>
pub const R_attr_contentAuthority : Int32 = 16843408

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contentDescription>
pub const R_attr_contentDescription : Int32 = 16843379

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contentInsetEnd>
pub const R_attr_contentInsetEnd : Int32 = 16843860

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contentInsetEndWithActions>
pub const R_attr_contentInsetEndWithActions : Int32 = 16844067

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contentInsetLeft>
pub const R_attr_contentInsetLeft : Int32 = 16843861

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contentInsetRight>
pub const R_attr_contentInsetRight : Int32 = 16843862

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contentInsetStart>
pub const R_attr_contentInsetStart : Int32 = 16843859

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contentInsetStartWithNavigation>
pub const R_attr_contentInsetStartWithNavigation : Int32 = 16844066

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contentSensitivity>
pub const R_attr_contentSensitivity : Int32 = 16844446

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contextClickable>
pub const R_attr_contextClickable : Int32 = 16844007

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contextDescription>
pub const R_attr_contextDescription : Int32 = 16844078

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contextPopupMenuStyle>
pub const R_attr_contextPopupMenuStyle : Int32 = 16844033

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#contextUri>
pub const R_attr_contextUri : Int32 = 16844077

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#controlX1>
pub const R_attr_controlX1 : Int32 = 16843772

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#controlX2>
pub const R_attr_controlX2 : Int32 = 16843774

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#controlY1>
pub const R_attr_controlY1 : Int32 = 16843773

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#controlY2>
pub const R_attr_controlY2 : Int32 = 16843775

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#countDown>
pub const R_attr_countDown : Int32 = 16844059

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#country>
pub const R_attr_country : Int32 = 16843962

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#cropToPadding>
pub const R_attr_cropToPadding : Int32 = 16843043

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#crossProfile>
pub const R_attr_crossProfile : Int32 = 16844302

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#cursorVisible>
pub const R_attr_cursorVisible : Int32 = 16843090

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#customNavigationLayout>
pub const R_attr_customNavigationLayout : Int32 = 16843474

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#customTokens>
pub const R_attr_customTokens : Int32 = 16843579

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#cycles>
pub const R_attr_cycles : Int32 = 16843220

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dashGap>
pub const R_attr_dashGap : Int32 = 16843175

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dashWidth>
pub const R_attr_dashWidth : Int32 = 16843174

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#data>
pub const R_attr_data : Int32 = 16842798

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dataExtractionRules>
pub const R_attr_dataExtractionRules : Int32 = 16844350

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#datePickerDialogTheme>
pub const R_attr_datePickerDialogTheme : Int32 = 16843948

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#datePickerMode>
pub const R_attr_datePickerMode : Int32 = 16843955

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#datePickerStyle>
pub const R_attr_datePickerStyle : Int32 = 16843612

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dateTextAppearance>
pub const R_attr_dateTextAppearance : Int32 = 16843593

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dayOfWeekBackground>
pub const R_attr_dayOfWeekBackground : Int32 = 16843924

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dayOfWeekTextAppearance>
pub const R_attr_dayOfWeekTextAppearance : Int32 = 16843925

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#debuggable>
pub const R_attr_debuggable : Int32 = 16842767

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#defaultFocusHighlightEnabled>
pub const R_attr_defaultFocusHighlightEnabled : Int32 = 16844130

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#defaultHeight>
pub const R_attr_defaultHeight : Int32 = 16844021

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#defaultLocale>
pub const R_attr_defaultLocale : Int32 = 16844424

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#defaultToDeviceProtectedStorage>
pub const R_attr_defaultToDeviceProtectedStorage : Int32 = 16844036

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#defaultValue>
pub const R_attr_defaultValue : Int32 = 16843245

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#defaultWidth>
pub const R_attr_defaultWidth : Int32 = 16844020

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#delay>
pub const R_attr_delay : Int32 = 16843212

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dependency>
pub const R_attr_dependency : Int32 = 16843244

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#descendantFocusability>
pub const R_attr_descendantFocusability : Int32 = 16842993

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#description>
pub const R_attr_description : Int32 = 16842784

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#detachWallpaper>
pub const R_attr_detachWallpaper : Int32 = 16843430

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#detailColumn>
pub const R_attr_detailColumn : Int32 = 16843427

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#detailSocialSummary>
pub const R_attr_detailSocialSummary : Int32 = 16843428

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#detailsElementBackground>
pub const R_attr_detailsElementBackground : Int32 = 16843598

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dial>
pub const R_attr_dial : Int32 = 16843010

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dialTint>
pub const R_attr_dialTint : Int32 = 16844342

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dialTintMode>
pub const R_attr_dialTintMode : Int32 = 16844343

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dialogCornerRadius>
pub const R_attr_dialogCornerRadius : Int32 = 16844145

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dialogIcon>
pub const R_attr_dialogIcon : Int32 = 16843252

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dialogLayout>
pub const R_attr_dialogLayout : Int32 = 16843255

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dialogMessage>
pub const R_attr_dialogMessage : Int32 = 16843251

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dialogPreferenceStyle>
pub const R_attr_dialogPreferenceStyle : Int32 = 16842897

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dialogPreferredPadding>
pub const R_attr_dialogPreferredPadding : Int32 = 16843987

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dialogTheme>
pub const R_attr_dialogTheme : Int32 = 16843528

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dialogTitle>
pub const R_attr_dialogTitle : Int32 = 16843250

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#digits>
pub const R_attr_digits : Int32 = 16843110

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#directBootAware>
pub const R_attr_directBootAware : Int32 = 16844037

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#direction>
pub const R_attr_direction : Int32 = 16843217

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#directionDescriptions>
pub const R_attr_directionDescriptions : Int32 = 16843681

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#directionPriority>
pub const R_attr_directionPriority : Int32 = 16843218

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#disableDependentsState>
pub const R_attr_disableDependentsState : Int32 = 16843249

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#disabledAlpha>
pub const R_attr_disabledAlpha : Int32 = 16842803

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#displayOptions>
pub const R_attr_displayOptions : Int32 = 16843472

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dither>
pub const R_attr_dither : Int32 = 16843036

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#divider>
pub const R_attr_divider : Int32 = 16843049

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dividerHeight>
pub const R_attr_dividerHeight : Int32 = 16843050

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dividerHorizontal>
pub const R_attr_dividerHorizontal : Int32 = 16843564

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dividerPadding>
pub const R_attr_dividerPadding : Int32 = 16843562

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dividerVertical>
pub const R_attr_dividerVertical : Int32 = 16843530

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#documentLaunchMode>
pub const R_attr_documentLaunchMode : Int32 = 16843845

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#drawSelectorOnTop>
pub const R_attr_drawSelectorOnTop : Int32 = 16843004

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#drawable>
pub const R_attr_drawable : Int32 = 16843161

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#drawableBottom>
pub const R_attr_drawableBottom : Int32 = 16843118

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#drawableEnd>
pub const R_attr_drawableEnd : Int32 = 16843667

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#drawableLeft>
pub const R_attr_drawableLeft : Int32 = 16843119

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#drawablePadding>
pub const R_attr_drawablePadding : Int32 = 16843121

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#drawableRight>
pub const R_attr_drawableRight : Int32 = 16843120

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#drawableStart>
pub const R_attr_drawableStart : Int32 = 16843666

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#drawableTint>
pub const R_attr_drawableTint : Int32 = 16843990

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#drawableTintMode>
pub const R_attr_drawableTintMode : Int32 = 16843991

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#drawableTop>
pub const R_attr_drawableTop : Int32 = 16843117

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#drawingCacheQuality>
pub const R_attr_drawingCacheQuality : Int32 = 16842984

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownAnchor>
pub const R_attr_dropDownAnchor : Int32 = 16843363

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownHeight>
pub const R_attr_dropDownHeight : Int32 = 16843395

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownHintAppearance>
pub const R_attr_dropDownHintAppearance : Int32 = 16842888

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownHorizontalOffset>
pub const R_attr_dropDownHorizontalOffset : Int32 = 16843436

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownItemStyle>
pub const R_attr_dropDownItemStyle : Int32 = 16842886

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownListViewStyle>
pub const R_attr_dropDownListViewStyle : Int32 = 16842861

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownSelector>
pub const R_attr_dropDownSelector : Int32 = 16843125

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownSpinnerStyle>
pub const R_attr_dropDownSpinnerStyle : Int32 = 16843478

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownVerticalOffset>
pub const R_attr_dropDownVerticalOffset : Int32 = 16843437

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#dropDownWidth>
pub const R_attr_dropDownWidth : Int32 = 16843362

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#duplicateParentState>
pub const R_attr_duplicateParentState : Int32 = 16842985

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#duration>
pub const R_attr_duration : Int32 = 16843160

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#editTextBackground>
pub const R_attr_editTextBackground : Int32 = 16843602

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#editTextColor>
pub const R_attr_editTextColor : Int32 = 16843601

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#editTextPreferenceStyle>
pub const R_attr_editTextPreferenceStyle : Int32 = 16842898

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#editTextStyle>
pub const R_attr_editTextStyle : Int32 = 16842862

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#editable>
pub const R_attr_editable : Int32 = 16843115

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#editorExtras>
pub const R_attr_editorExtras : Int32 = 16843300

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#effectColor>
pub const R_attr_effectColor : Int32 = 16844361

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#elegantTextHeight>
pub const R_attr_elegantTextHeight : Int32 = 16843869

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#elevation>
pub const R_attr_elevation : Int32 = 16843840

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#ellipsize>
pub const R_attr_ellipsize : Int32 = 16842923

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#ems>
pub const R_attr_ems : Int32 = 16843096

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#enableOnBackInvokedCallback>
pub const R_attr_enableOnBackInvokedCallback : Int32 = 16844396

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#enableTextStylingShortcuts>
pub const R_attr_enableTextStylingShortcuts : Int32 = 16844408

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#enableVrMode>
pub const R_attr_enableVrMode : Int32 = 16844069

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#enabled>
pub const R_attr_enabled : Int32 = 16842766

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#end>
pub const R_attr_end : Int32 = 16843996

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#endColor>
pub const R_attr_endColor : Int32 = 16843166

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#endX>
pub const R_attr_endX : Int32 = 16844050

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#endY>
pub const R_attr_endY : Int32 = 16844051

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#endYear>
pub const R_attr_endYear : Int32 = 16843133

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#enforceNavigationBarContrast>
pub const R_attr_enforceNavigationBarContrast : Int32 = 16844293

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#enforceStatusBarContrast>
pub const R_attr_enforceStatusBarContrast : Int32 = 16844292

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#enterFadeDuration>
pub const R_attr_enterFadeDuration : Int32 = 16843532

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#entries>
pub const R_attr_entries : Int32 = 16842930

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#entryValues>
pub const R_attr_entryValues : Int32 = 16843256

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#eventsInterceptionEnabled>
pub const R_attr_eventsInterceptionEnabled : Int32 = 16843389

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#excludeClass>
pub const R_attr_excludeClass : Int32 = 16843842

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#excludeFromRecents>
pub const R_attr_excludeFromRecents : Int32 = 16842775

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#excludeId>
pub const R_attr_excludeId : Int32 = 16843841

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#excludeName>
pub const R_attr_excludeName : Int32 = 16843854

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#exitFadeDuration>
pub const R_attr_exitFadeDuration : Int32 = 16843533

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListPreferredChildIndicatorLeft>
pub const R_attr_expandableListPreferredChildIndicatorLeft : Int32 = 16842834

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListPreferredChildIndicatorRight>
pub const R_attr_expandableListPreferredChildIndicatorRight : Int32 = 16842835

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListPreferredChildPaddingLeft>
pub const R_attr_expandableListPreferredChildPaddingLeft : Int32 = 16842831

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListPreferredItemIndicatorLeft>
pub const R_attr_expandableListPreferredItemIndicatorLeft : Int32 = 16842832

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListPreferredItemIndicatorRight>
pub const R_attr_expandableListPreferredItemIndicatorRight : Int32 = 16842833

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListPreferredItemPaddingLeft>
pub const R_attr_expandableListPreferredItemPaddingLeft : Int32 = 16842830

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListViewStyle>
pub const R_attr_expandableListViewStyle : Int32 = 16842863

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#expandableListViewWhiteStyle>
pub const R_attr_expandableListViewWhiteStyle : Int32 = 16843446

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#exported>
pub const R_attr_exported : Int32 = 16842768

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#externalService>
pub const R_attr_externalService : Int32 = 16844046

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#extraTension>
pub const R_attr_extraTension : Int32 = 16843371

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#extractNativeLibs>
pub const R_attr_extractNativeLibs : Int32 = 16844010

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#factor>
pub const R_attr_factor : Int32 = 16843219

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fadeDuration>
pub const R_attr_fadeDuration : Int32 = 16843384

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fadeEnabled>
pub const R_attr_fadeEnabled : Int32 = 16843390

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fadeOffset>
pub const R_attr_fadeOffset : Int32 = 16843383

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fadeScrollbars>
pub const R_attr_fadeScrollbars : Int32 = 16843434

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fadingEdge>
pub const R_attr_fadingEdge : Int32 = 16842975

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fadingEdgeLength>
pub const R_attr_fadingEdgeLength : Int32 = 16842976

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fadingMode>
pub const R_attr_fadingMode : Int32 = 16843745

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fallbackLineSpacing>
pub const R_attr_fallbackLineSpacing : Int32 = 16844155

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollAlwaysVisible>
pub const R_attr_fastScrollAlwaysVisible : Int32 = 16843573

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollEnabled>
pub const R_attr_fastScrollEnabled : Int32 = 16843302

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollOverlayPosition>
pub const R_attr_fastScrollOverlayPosition : Int32 = 16843578

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollPreviewBackgroundLeft>
pub const R_attr_fastScrollPreviewBackgroundLeft : Int32 = 16843575

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollPreviewBackgroundRight>
pub const R_attr_fastScrollPreviewBackgroundRight : Int32 = 16843576

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollStyle>
pub const R_attr_fastScrollStyle : Int32 = 16843767

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollTextColor>
pub const R_attr_fastScrollTextColor : Int32 = 16843609

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollThumbDrawable>
pub const R_attr_fastScrollThumbDrawable : Int32 = 16843574

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fastScrollTrackDrawable>
pub const R_attr_fastScrollTrackDrawable : Int32 = 16843577

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fillAfter>
pub const R_attr_fillAfter : Int32 = 16843197

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fillAlpha>
pub const R_attr_fillAlpha : Int32 = 16843980

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fillBefore>
pub const R_attr_fillBefore : Int32 = 16843196

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fillColor>
pub const R_attr_fillColor : Int32 = 16843780

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fillEnabled>
pub const R_attr_fillEnabled : Int32 = 16843343

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fillType>
pub const R_attr_fillType : Int32 = 16844062

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fillViewport>
pub const R_attr_fillViewport : Int32 = 16843130

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#filter>
pub const R_attr_filter : Int32 = 16843035

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#filterTouchesWhenObscured>
pub const R_attr_filterTouchesWhenObscured : Int32 = 16843460

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fingerprintAuthDrawable>
pub const R_attr_fingerprintAuthDrawable : Int32 = 16844008

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#finishOnCloseSystemDialogs>
pub const R_attr_finishOnCloseSystemDialogs : Int32 = 16843431

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#finishOnTaskLaunch>
pub const R_attr_finishOnTaskLaunch : Int32 = 16842772

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#firstBaselineToTopHeight>
pub const R_attr_firstBaselineToTopHeight : Int32 = 16844157

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#firstDayOfWeek>
pub const R_attr_firstDayOfWeek : Int32 = 16843581

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fitsSystemWindows>
pub const R_attr_fitsSystemWindows : Int32 = 16842973

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#flipInterval>
pub const R_attr_flipInterval : Int32 = 16843129

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#focusable>
pub const R_attr_focusable : Int32 = 16842970

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#focusableInTouchMode>
pub const R_attr_focusableInTouchMode : Int32 = 16842971

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#focusedByDefault>
pub const R_attr_focusedByDefault : Int32 = 16844100

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#focusedMonthDateColor>
pub const R_attr_focusedMonthDateColor : Int32 = 16843587

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#focusedSearchResultHighlightColor>
pub const R_attr_focusedSearchResultHighlightColor : Int32 = 16844419

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#font>
pub const R_attr_font : Int32 = 16844082

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fontFamily>
pub const R_attr_fontFamily : Int32 = 16843692

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fontFeatureSettings>
pub const R_attr_fontFeatureSettings : Int32 = 16843959

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fontProviderAuthority>
pub const R_attr_fontProviderAuthority : Int32 = 16844112

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fontProviderCerts>
pub const R_attr_fontProviderCerts : Int32 = 16844125

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fontProviderPackage>
pub const R_attr_fontProviderPackage : Int32 = 16844119

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fontProviderQuery>
pub const R_attr_fontProviderQuery : Int32 = 16844113

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fontProviderSystemFontFamily>
pub const R_attr_fontProviderSystemFontFamily : Int32 = 16844322

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fontStyle>
pub const R_attr_fontStyle : Int32 = 16844095

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fontVariationSettings>
pub const R_attr_fontVariationSettings : Int32 = 16844144

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fontWeight>
pub const R_attr_fontWeight : Int32 = 16844083

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#footerDividersEnabled>
pub const R_attr_footerDividersEnabled : Int32 = 16843311

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#forceDarkAllowed>
pub const R_attr_forceDarkAllowed : Int32 = 16844172

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#forceHasOverlappingRendering>
pub const R_attr_forceHasOverlappingRendering : Int32 = 16844065

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#forceQueryable>
pub const R_attr_forceQueryable : Int32 = 16844296

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#forceUriPermissions>
pub const R_attr_forceUriPermissions : Int32 = 16844191

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#foreground>
pub const R_attr_foreground : Int32 = 16843017

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#foregroundGravity>
pub const R_attr_foregroundGravity : Int32 = 16843264

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#foregroundServiceType>
pub const R_attr_foregroundServiceType : Int32 = 16844185

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#foregroundTint>
pub const R_attr_foregroundTint : Int32 = 16843885

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#foregroundTintMode>
pub const R_attr_foregroundTintMode : Int32 = 16843886

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#format>
pub const R_attr_format : Int32 = 16843013

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#format12Hour>
pub const R_attr_format12Hour : Int32 = 16843722

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#format24Hour>
pub const R_attr_format24Hour : Int32 = 16843723

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fraction>
pub const R_attr_fraction : Int32 = 16843992

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragment>
pub const R_attr_fragment : Int32 = 16843491

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentAdvancedPattern>
pub const R_attr_fragmentAdvancedPattern : Int32 = 16844438

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentAllowEnterTransitionOverlap>
pub const R_attr_fragmentAllowEnterTransitionOverlap : Int32 = 16843976

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentAllowReturnTransitionOverlap>
pub const R_attr_fragmentAllowReturnTransitionOverlap : Int32 = 16843977

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentCloseEnterAnimation>
pub const R_attr_fragmentCloseEnterAnimation : Int32 = 16843495

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentCloseExitAnimation>
pub const R_attr_fragmentCloseExitAnimation : Int32 = 16843496

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentEnterTransition>
pub const R_attr_fragmentEnterTransition : Int32 = 16843971

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentExitTransition>
pub const R_attr_fragmentExitTransition : Int32 = 16843970

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentFadeEnterAnimation>
pub const R_attr_fragmentFadeEnterAnimation : Int32 = 16843497

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentFadeExitAnimation>
pub const R_attr_fragmentFadeExitAnimation : Int32 = 16843498

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentOpenEnterAnimation>
pub const R_attr_fragmentOpenEnterAnimation : Int32 = 16843493

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentOpenExitAnimation>
pub const R_attr_fragmentOpenExitAnimation : Int32 = 16843494

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentPattern>
pub const R_attr_fragmentPattern : Int32 = 16844437

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentPrefix>
pub const R_attr_fragmentPrefix : Int32 = 16844436

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentReenterTransition>
pub const R_attr_fragmentReenterTransition : Int32 = 16843975

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentReturnTransition>
pub const R_attr_fragmentReturnTransition : Int32 = 16843973

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentSharedElementEnterTransition>
pub const R_attr_fragmentSharedElementEnterTransition : Int32 = 16843972

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentSharedElementReturnTransition>
pub const R_attr_fragmentSharedElementReturnTransition : Int32 = 16843974

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fragmentSuffix>
pub const R_attr_fragmentSuffix : Int32 = 16844439

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#freezesText>
pub const R_attr_freezesText : Int32 = 16843116

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fromAlpha>
pub const R_attr_fromAlpha : Int32 = 16843210

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fromDegrees>
pub const R_attr_fromDegrees : Int32 = 16843187

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fromExtendBottom>
pub const R_attr_fromExtendBottom : Int32 = 16844386

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fromExtendLeft>
pub const R_attr_fromExtendLeft : Int32 = 16844383

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fromExtendRight>
pub const R_attr_fromExtendRight : Int32 = 16844385

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fromExtendTop>
pub const R_attr_fromExtendTop : Int32 = 16844384

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fromId>
pub const R_attr_fromId : Int32 = 16843850

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fromScene>
pub const R_attr_fromScene : Int32 = 16843741

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fromXDelta>
pub const R_attr_fromXDelta : Int32 = 16843206

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fromXScale>
pub const R_attr_fromXScale : Int32 = 16843202

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fromYDelta>
pub const R_attr_fromYDelta : Int32 = 16843208

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fromYScale>
pub const R_attr_fromYScale : Int32 = 16843204

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fullBackupContent>
pub const R_attr_fullBackupContent : Int32 = 16844011

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fullBackupOnly>
pub const R_attr_fullBackupOnly : Int32 = 16843891

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fullBright>
pub const R_attr_fullBright : Int32 = 16842954

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#fullDark>
pub const R_attr_fullDark : Int32 = 16842950

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#functionalTest>
pub const R_attr_functionalTest : Int32 = 16842787

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#galleryItemBackground>
pub const R_attr_galleryItemBackground : Int32 = 16842828

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#galleryStyle>
pub const R_attr_galleryStyle : Int32 = 16842864

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#gestureColor>
pub const R_attr_gestureColor : Int32 = 16843381

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#gestureStrokeAngleThreshold>
pub const R_attr_gestureStrokeAngleThreshold : Int32 = 16843388

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#gestureStrokeLengthThreshold>
pub const R_attr_gestureStrokeLengthThreshold : Int32 = 16843386

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#gestureStrokeSquarenessThreshold>
pub const R_attr_gestureStrokeSquarenessThreshold : Int32 = 16843387

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#gestureStrokeType>
pub const R_attr_gestureStrokeType : Int32 = 16843385

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#gestureStrokeWidth>
pub const R_attr_gestureStrokeWidth : Int32 = 16843380

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#glEsVersion>
pub const R_attr_glEsVersion : Int32 = 16843393

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#goIcon>
pub const R_attr_goIcon : Int32 = 16843906

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#gradientRadius>
pub const R_attr_gradientRadius : Int32 = 16843172

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#grantUriPermissions>
pub const R_attr_grantUriPermissions : Int32 = 16842779

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#gravity>
pub const R_attr_gravity : Int32 = 16842927

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#gridViewStyle>
pub const R_attr_gridViewStyle : Int32 = 16842865

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#groupIndicator>
pub const R_attr_groupIndicator : Int32 = 16843019

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#gwpAsanMode>
pub const R_attr_gwpAsanMode : Int32 = 16844310

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hand_hour>
pub const R_attr_hand_hour : Int32 = 16843011

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hand_hourTint>
pub const R_attr_hand_hourTint : Int32 = 16844344

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hand_hourTintMode>
pub const R_attr_hand_hourTintMode : Int32 = 16844345

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hand_minute>
pub const R_attr_hand_minute : Int32 = 16843012

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hand_minuteTint>
pub const R_attr_hand_minuteTint : Int32 = 16844346

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hand_minuteTintMode>
pub const R_attr_hand_minuteTintMode : Int32 = 16844347

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hand_second>
pub const R_attr_hand_second : Int32 = 16844323

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hand_secondTint>
pub const R_attr_hand_secondTint : Int32 = 16844348

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hand_secondTintMode>
pub const R_attr_hand_secondTintMode : Int32 = 16844349

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#handle>
pub const R_attr_handle : Int32 = 16843354

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#handleProfiling>
pub const R_attr_handleProfiling : Int32 = 16842786

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#handwritingBoundsOffsetBottom>
pub const R_attr_handwritingBoundsOffsetBottom : Int32 = 16844406

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#handwritingBoundsOffsetLeft>
pub const R_attr_handwritingBoundsOffsetLeft : Int32 = 16844403

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#handwritingBoundsOffsetRight>
pub const R_attr_handwritingBoundsOffsetRight : Int32 = 16844405

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#handwritingBoundsOffsetTop>
pub const R_attr_handwritingBoundsOffsetTop : Int32 = 16844404

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hapticFeedbackEnabled>
pub const R_attr_hapticFeedbackEnabled : Int32 = 16843358

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hardwareAccelerated>
pub const R_attr_hardwareAccelerated : Int32 = 16843475

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hasCode>
pub const R_attr_hasCode : Int32 = 16842764

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hasFragileUserData>
pub const R_attr_hasFragileUserData : Int32 = 16844186

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#headerAmPmTextAppearance>
pub const R_attr_headerAmPmTextAppearance : Int32 = 16843936

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#headerBackground>
pub const R_attr_headerBackground : Int32 = 16843055

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#headerDayOfMonthTextAppearance>
pub const R_attr_headerDayOfMonthTextAppearance : Int32 = 16843927

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#headerDividersEnabled>
pub const R_attr_headerDividersEnabled : Int32 = 16843310

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#headerMonthTextAppearance>
pub const R_attr_headerMonthTextAppearance : Int32 = 16843926

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#headerTimeTextAppearance>
pub const R_attr_headerTimeTextAppearance : Int32 = 16843935

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#headerYearTextAppearance>
pub const R_attr_headerYearTextAppearance : Int32 = 16843928

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#height>
pub const R_attr_height : Int32 = 16843093

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hideOnContentScroll>
pub const R_attr_hideOnContentScroll : Int32 = 16843843

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hint>
pub const R_attr_hint : Int32 = 16843088

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#homeAsUpIndicator>
pub const R_attr_homeAsUpIndicator : Int32 = 16843531

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#homeLayout>
pub const R_attr_homeLayout : Int32 = 16843549

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#horizontalDivider>
pub const R_attr_horizontalDivider : Int32 = 16843053

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#horizontalGap>
pub const R_attr_horizontalGap : Int32 = 16843327

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#horizontalScrollViewStyle>
pub const R_attr_horizontalScrollViewStyle : Int32 = 16843603

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#horizontalSpacing>
pub const R_attr_horizontalSpacing : Int32 = 16843028

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#host>
pub const R_attr_host : Int32 = 16842792

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hotSpotX>
pub const R_attr_hotSpotX : Int32 = 16844055

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hotSpotY>
pub const R_attr_hotSpotY : Int32 = 16844056

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#htmlDescription>
pub const R_attr_htmlDescription : Int32 = 16844299

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#hyphenationFrequency>
pub const R_attr_hyphenationFrequency : Int32 = 16843998

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#icon>
pub const R_attr_icon : Int32 = 16842754

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#iconPreview>
pub const R_attr_iconPreview : Int32 = 16843337

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#iconSpaceReserved>
pub const R_attr_iconSpaceReserved : Int32 = 16844129

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#iconTint>
pub const R_attr_iconTint : Int32 = 16844126

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#iconTintMode>
pub const R_attr_iconTintMode : Int32 = 16844127

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#iconifiedByDefault>
pub const R_attr_iconifiedByDefault : Int32 = 16843514

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#id>
pub const R_attr_id : Int32 = 16842960

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#identifier>
pub const R_attr_identifier : Int32 = 16844294

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#ignoreGravity>
pub const R_attr_ignoreGravity : Int32 = 16843263

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#imageButtonStyle>
pub const R_attr_imageButtonStyle : Int32 = 16842866

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#imageWellStyle>
pub const R_attr_imageWellStyle : Int32 = 16842867

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#imeActionId>
pub const R_attr_imeActionId : Int32 = 16843366

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#imeActionLabel>
pub const R_attr_imeActionLabel : Int32 = 16843365

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#imeExtractEnterAnimation>
pub const R_attr_imeExtractEnterAnimation : Int32 = 16843368

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#imeExtractExitAnimation>
pub const R_attr_imeExtractExitAnimation : Int32 = 16843369

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#imeFullscreenBackground>
pub const R_attr_imeFullscreenBackground : Int32 = 16843308

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#imeOptions>
pub const R_attr_imeOptions : Int32 = 16843364

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#imeSubtypeExtraValue>
pub const R_attr_imeSubtypeExtraValue : Int32 = 16843502

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#imeSubtypeLocale>
pub const R_attr_imeSubtypeLocale : Int32 = 16843500

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#imeSubtypeMode>
pub const R_attr_imeSubtypeMode : Int32 = 16843501

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#immersive>
pub const R_attr_immersive : Int32 = 16843456

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#importantForAccessibility>
pub const R_attr_importantForAccessibility : Int32 = 16843690

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#importantForAutofill>
pub const R_attr_importantForAutofill : Int32 = 16844120

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#importantForContentCapture>
pub const R_attr_importantForContentCapture : Int32 = 16844295

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#inAnimation>
pub const R_attr_inAnimation : Int32 = 16843127

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#includeFontPadding>
pub const R_attr_includeFontPadding : Int32 = 16843103

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#includeInGlobalSearch>
pub const R_attr_includeInGlobalSearch : Int32 = 16843374

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminate>
pub const R_attr_indeterminate : Int32 = 16843065

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateBehavior>
pub const R_attr_indeterminateBehavior : Int32 = 16843070

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateDrawable>
pub const R_attr_indeterminateDrawable : Int32 = 16843067

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateDuration>
pub const R_attr_indeterminateDuration : Int32 = 16843069

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateOnly>
pub const R_attr_indeterminateOnly : Int32 = 16843066

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateProgressStyle>
pub const R_attr_indeterminateProgressStyle : Int32 = 16843544

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateTint>
pub const R_attr_indeterminateTint : Int32 = 16843881

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#indeterminateTintMode>
pub const R_attr_indeterminateTintMode : Int32 = 16843882

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#indicatorEnd>
pub const R_attr_indicatorEnd : Int32 = 16843730

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#indicatorLeft>
pub const R_attr_indicatorLeft : Int32 = 16843021

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#indicatorRight>
pub const R_attr_indicatorRight : Int32 = 16843022

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#indicatorStart>
pub const R_attr_indicatorStart : Int32 = 16843729

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#inflatedId>
pub const R_attr_inflatedId : Int32 = 16842995

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#inheritShowWhenLocked>
pub const R_attr_inheritShowWhenLocked : Int32 = 16844188

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#initOrder>
pub const R_attr_initOrder : Int32 = 16842778

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#initialKeyguardLayout>
pub const R_attr_initialKeyguardLayout : Int32 = 16843714

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#initialLayout>
pub const R_attr_initialLayout : Int32 = 16843345

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#innerRadius>
pub const R_attr_innerRadius : Int32 = 16843359

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#innerRadiusRatio>
pub const R_attr_innerRadiusRatio : Int32 = 16843163

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#inputMethod>
pub const R_attr_inputMethod : Int32 = 16843112

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#inputType>
pub const R_attr_inputType : Int32 = 16843296

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#inset>
pub const R_attr_inset : Int32 = 16843957

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#insetBottom>
pub const R_attr_insetBottom : Int32 = 16843194

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#insetLeft>
pub const R_attr_insetLeft : Int32 = 16843191

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#insetRight>
pub const R_attr_insetRight : Int32 = 16843192

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#insetTop>
pub const R_attr_insetTop : Int32 = 16843193

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#installLocation>
pub const R_attr_installLocation : Int32 = 16843447

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#interactiveUiTimeout>
pub const R_attr_interactiveUiTimeout : Int32 = 16844181

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#interpolator>
pub const R_attr_interpolator : Int32 = 16843073

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#intro>
pub const R_attr_intro : Int32 = 16844395

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isAccessibilityTool>
pub const R_attr_isAccessibilityTool : Int32 = 16844353

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isAlwaysSyncable>
pub const R_attr_isAlwaysSyncable : Int32 = 16843571

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isAsciiCapable>
pub const R_attr_isAsciiCapable : Int32 = 16843753

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isAuxiliary>
pub const R_attr_isAuxiliary : Int32 = 16843647

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isCredential>
pub const R_attr_isCredential : Int32 = 16844417

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isDefault>
pub const R_attr_isDefault : Int32 = 16843297

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isFeatureSplit>
pub const R_attr_isFeatureSplit : Int32 = 16844123

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isGame>
pub const R_attr_isGame : Int32 = 16843764

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isIndicator>
pub const R_attr_isIndicator : Int32 = 16843079

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isLightTheme>
pub const R_attr_isLightTheme : Int32 = 16844176

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isModifier>
pub const R_attr_isModifier : Int32 = 16843334

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isRepeatable>
pub const R_attr_isRepeatable : Int32 = 16843336

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isScrollContainer>
pub const R_attr_isScrollContainer : Int32 = 16843342

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isSplitRequired>
pub const R_attr_isSplitRequired : Int32 = 16844177

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isStatic>
pub const R_attr_isStatic : Int32 = 16844122

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isSticky>
pub const R_attr_isSticky : Int32 = 16843335

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isolatedProcess>
pub const R_attr_isolatedProcess : Int32 = 16843689

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#isolatedSplits>
pub const R_attr_isolatedSplits : Int32 = 16844107

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#itemBackground>
pub const R_attr_itemBackground : Int32 = 16843056

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#itemIconDisabledAlpha>
pub const R_attr_itemIconDisabledAlpha : Int32 = 16843057

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#itemPadding>
pub const R_attr_itemPadding : Int32 = 16843565

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#itemTextAppearance>
pub const R_attr_itemTextAppearance : Int32 = 16843052

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#justificationMode>
pub const R_attr_justificationMode : Int32 = 16844135

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keepScreenOn>
pub const R_attr_keepScreenOn : Int32 = 16843286

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#key>
pub const R_attr_key : Int32 = 16843240

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyBackground>
pub const R_attr_keyBackground : Int32 = 16843315

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyEdgeFlags>
pub const R_attr_keyEdgeFlags : Int32 = 16843333

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyHeight>
pub const R_attr_keyHeight : Int32 = 16843326

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyIcon>
pub const R_attr_keyIcon : Int32 = 16843340

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyLabel>
pub const R_attr_keyLabel : Int32 = 16843339

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyOutputText>
pub const R_attr_keyOutputText : Int32 = 16843338

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyPreviewHeight>
pub const R_attr_keyPreviewHeight : Int32 = 16843321

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyPreviewLayout>
pub const R_attr_keyPreviewLayout : Int32 = 16843319

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyPreviewOffset>
pub const R_attr_keyPreviewOffset : Int32 = 16843320

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keySet>
pub const R_attr_keySet : Int32 = 16843739

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyTextColor>
pub const R_attr_keyTextColor : Int32 = 16843318

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyTextSize>
pub const R_attr_keyTextSize : Int32 = 16843316

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyWidth>
pub const R_attr_keyWidth : Int32 = 16843325

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyboardLayout>
pub const R_attr_keyboardLayout : Int32 = 16843691

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyboardLayoutType>
pub const R_attr_keyboardLayoutType : Int32 = 16844415

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyboardLocale>
pub const R_attr_keyboardLocale : Int32 = 16844414

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyboardMode>
pub const R_attr_keyboardMode : Int32 = 16843341

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keyboardNavigationCluster>
pub const R_attr_keyboardNavigationCluster : Int32 = 16844096

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#keycode>
pub const R_attr_keycode : Int32 = 16842949

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#killAfterRestore>
pub const R_attr_killAfterRestore : Int32 = 16843420

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#knownActivityEmbeddingCerts>
pub const R_attr_knownActivityEmbeddingCerts : Int32 = 16844394

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#knownCerts>
pub const R_attr_knownCerts : Int32 = 16844330

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#lStar>
pub const R_attr_lStar : Int32 = 16844359

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#label>
pub const R_attr_label : Int32 = 16842753

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#labelFor>
pub const R_attr_labelFor : Int32 = 16843718

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#labelTextSize>
pub const R_attr_labelTextSize : Int32 = 16843317

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#languageTag>
pub const R_attr_languageTag : Int32 = 16844040

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#largeHeap>
pub const R_attr_largeHeap : Int32 = 16843610

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#largeScreens>
pub const R_attr_largeScreens : Int32 = 16843398

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#largestWidthLimitDp>
pub const R_attr_largestWidthLimitDp : Int32 = 16843622

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#lastBaselineToBottomHeight>
pub const R_attr_lastBaselineToBottomHeight : Int32 = 16844158

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#launchMode>
pub const R_attr_launchMode : Int32 = 16842781

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#launchTaskBehindSourceAnimation>
pub const R_attr_launchTaskBehindSourceAnimation : Int32 = 16843922

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#launchTaskBehindTargetAnimation>
pub const R_attr_launchTaskBehindTargetAnimation : Int32 = 16843921

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layerType>
pub const R_attr_layerType : Int32 = 16843604

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout>
pub const R_attr_layout : Int32 = 16842994

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layoutAnimation>
pub const R_attr_layoutAnimation : Int32 = 16842988

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layoutDirection>
pub const R_attr_layoutDirection : Int32 = 16843698

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layoutMode>
pub const R_attr_layoutMode : Int32 = 16843738

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_above>
pub const R_attr_layout_above : Int32 = 16843140

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignBaseline>
pub const R_attr_layout_alignBaseline : Int32 = 16843142

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignBottom>
pub const R_attr_layout_alignBottom : Int32 = 16843146

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignEnd>
pub const R_attr_layout_alignEnd : Int32 = 16843706

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignLeft>
pub const R_attr_layout_alignLeft : Int32 = 16843143

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignParentBottom>
pub const R_attr_layout_alignParentBottom : Int32 = 16843150

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignParentEnd>
pub const R_attr_layout_alignParentEnd : Int32 = 16843708

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignParentLeft>
pub const R_attr_layout_alignParentLeft : Int32 = 16843147

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignParentRight>
pub const R_attr_layout_alignParentRight : Int32 = 16843149

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignParentStart>
pub const R_attr_layout_alignParentStart : Int32 = 16843707

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignParentTop>
pub const R_attr_layout_alignParentTop : Int32 = 16843148

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignRight>
pub const R_attr_layout_alignRight : Int32 = 16843145

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignStart>
pub const R_attr_layout_alignStart : Int32 = 16843705

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignTop>
pub const R_attr_layout_alignTop : Int32 = 16843144

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_alignWithParentIfMissing>
pub const R_attr_layout_alignWithParentIfMissing : Int32 = 16843154

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_below>
pub const R_attr_layout_below : Int32 = 16843141

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_centerHorizontal>
pub const R_attr_layout_centerHorizontal : Int32 = 16843152

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_centerInParent>
pub const R_attr_layout_centerInParent : Int32 = 16843151

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_centerVertical>
pub const R_attr_layout_centerVertical : Int32 = 16843153

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_column>
pub const R_attr_layout_column : Int32 = 16843084

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_columnSpan>
pub const R_attr_layout_columnSpan : Int32 = 16843645

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_columnWeight>
pub const R_attr_layout_columnWeight : Int32 = 16843865

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_gravity>
pub const R_attr_layout_gravity : Int32 = 16842931

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_height>
pub const R_attr_layout_height : Int32 = 16842997

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_margin>
pub const R_attr_layout_margin : Int32 = 16842998

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginBottom>
pub const R_attr_layout_marginBottom : Int32 = 16843002

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginEnd>
pub const R_attr_layout_marginEnd : Int32 = 16843702

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginHorizontal>
pub const R_attr_layout_marginHorizontal : Int32 = 16844091

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginLeft>
pub const R_attr_layout_marginLeft : Int32 = 16842999

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginRight>
pub const R_attr_layout_marginRight : Int32 = 16843001

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginStart>
pub const R_attr_layout_marginStart : Int32 = 16843701

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginTop>
pub const R_attr_layout_marginTop : Int32 = 16843000

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_marginVertical>
pub const R_attr_layout_marginVertical : Int32 = 16844092

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_row>
pub const R_attr_layout_row : Int32 = 16843643

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_rowSpan>
pub const R_attr_layout_rowSpan : Int32 = 16843644

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_rowWeight>
pub const R_attr_layout_rowWeight : Int32 = 16843864

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_scale>
pub const R_attr_layout_scale : Int32 = 16843155

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_span>
pub const R_attr_layout_span : Int32 = 16843085

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_toEndOf>
pub const R_attr_layout_toEndOf : Int32 = 16843704

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_toLeftOf>
pub const R_attr_layout_toLeftOf : Int32 = 16843138

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_toRightOf>
pub const R_attr_layout_toRightOf : Int32 = 16843139

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_toStartOf>
pub const R_attr_layout_toStartOf : Int32 = 16843703

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_weight>
pub const R_attr_layout_weight : Int32 = 16843137

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_width>
pub const R_attr_layout_width : Int32 = 16842996

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_x>
pub const R_attr_layout_x : Int32 = 16843135

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#layout_y>
pub const R_attr_layout_y : Int32 = 16843136

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#left>
pub const R_attr_left : Int32 = 16843181

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#letterSpacing>
pub const R_attr_letterSpacing : Int32 = 16843958

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#level>
pub const R_attr_level : Int32 = 16844032

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#lineBreakStyle>
pub const R_attr_lineBreakStyle : Int32 = 16844398

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#lineBreakWordStyle>
pub const R_attr_lineBreakWordStyle : Int32 = 16844399

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#lineHeight>
pub const R_attr_lineHeight : Int32 = 16844159

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#lineSpacingExtra>
pub const R_attr_lineSpacingExtra : Int32 = 16843287

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#lineSpacingMultiplier>
pub const R_attr_lineSpacingMultiplier : Int32 = 16843288

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#lines>
pub const R_attr_lines : Int32 = 16843092

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#linksClickable>
pub const R_attr_linksClickable : Int32 = 16842929

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listChoiceBackgroundIndicator>
pub const R_attr_listChoiceBackgroundIndicator : Int32 = 16843504

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listChoiceIndicatorMultiple>
pub const R_attr_listChoiceIndicatorMultiple : Int32 = 16843290

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listChoiceIndicatorSingle>
pub const R_attr_listChoiceIndicatorSingle : Int32 = 16843289

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listDivider>
pub const R_attr_listDivider : Int32 = 16843284

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listDividerAlertDialog>
pub const R_attr_listDividerAlertDialog : Int32 = 16843525

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listMenuViewStyle>
pub const R_attr_listMenuViewStyle : Int32 = 16844018

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listPopupWindowStyle>
pub const R_attr_listPopupWindowStyle : Int32 = 16843519

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemHeight>
pub const R_attr_listPreferredItemHeight : Int32 = 16842829

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemHeightLarge>
pub const R_attr_listPreferredItemHeightLarge : Int32 = 16843654

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemHeightSmall>
pub const R_attr_listPreferredItemHeightSmall : Int32 = 16843655

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemPaddingEnd>
pub const R_attr_listPreferredItemPaddingEnd : Int32 = 16843710

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemPaddingLeft>
pub const R_attr_listPreferredItemPaddingLeft : Int32 = 16843683

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemPaddingRight>
pub const R_attr_listPreferredItemPaddingRight : Int32 = 16843684

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listPreferredItemPaddingStart>
pub const R_attr_listPreferredItemPaddingStart : Int32 = 16843709

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listSelector>
pub const R_attr_listSelector : Int32 = 16843003

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listSeparatorTextViewStyle>
pub const R_attr_listSeparatorTextViewStyle : Int32 = 16843272

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listViewStyle>
pub const R_attr_listViewStyle : Int32 = 16842868

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#listViewWhiteStyle>
pub const R_attr_listViewWhiteStyle : Int32 = 16842869

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#localeConfig>
pub const R_attr_localeConfig : Int32 = 16844379

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#lockTaskMode>
pub const R_attr_lockTaskMode : Int32 = 16844013

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#logo>
pub const R_attr_logo : Int32 = 16843454

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#logoDescription>
pub const R_attr_logoDescription : Int32 = 16844009

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#longClickable>
pub const R_attr_longClickable : Int32 = 16842982

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#loopViews>
pub const R_attr_loopViews : Int32 = 16843527

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#manageSpaceActivity>
pub const R_attr_manageSpaceActivity : Int32 = 16842756

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#mapViewStyle>
pub const R_attr_mapViewStyle : Int32 = 16842890

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#marqueeRepeatLimit>
pub const R_attr_marqueeRepeatLimit : Int32 = 16843293

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#matchOrder>
pub const R_attr_matchOrder : Int32 = 16843855

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#max>
pub const R_attr_max : Int32 = 16843062

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxAspectRatio>
pub const R_attr_maxAspectRatio : Int32 = 16844128

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxButtonHeight>
pub const R_attr_maxButtonHeight : Int32 = 16844029

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxDate>
pub const R_attr_maxDate : Int32 = 16843584

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxEms>
pub const R_attr_maxEms : Int32 = 16843095

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxHeight>
pub const R_attr_maxHeight : Int32 = 16843040

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxItemsPerRow>
pub const R_attr_maxItemsPerRow : Int32 = 16843060

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxLength>
pub const R_attr_maxLength : Int32 = 16843104

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxLevel>
pub const R_attr_maxLevel : Int32 = 16843186

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxLines>
pub const R_attr_maxLines : Int32 = 16843091

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxLongVersionCode>
pub const R_attr_maxLongVersionCode : Int32 = 16844163

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxRecents>
pub const R_attr_maxRecents : Int32 = 16843846

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxResizeHeight>
pub const R_attr_maxResizeHeight : Int32 = 16844339

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxResizeWidth>
pub const R_attr_maxResizeWidth : Int32 = 16844338

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxRows>
pub const R_attr_maxRows : Int32 = 16843059

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxSdkVersion>
pub const R_attr_maxSdkVersion : Int32 = 16843377

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maxWidth>
pub const R_attr_maxWidth : Int32 = 16843039

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#maximumAngle>
pub const R_attr_maximumAngle : Int32 = 16843903

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#measureAllChildren>
pub const R_attr_measureAllChildren : Int32 = 16843018

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#measureWithLargestChild>
pub const R_attr_measureWithLargestChild : Int32 = 16843476

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#mediaRouteButtonStyle>
pub const R_attr_mediaRouteButtonStyle : Int32 = 16843693

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#mediaRouteTypes>
pub const R_attr_mediaRouteTypes : Int32 = 16843694

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#memtagMode>
pub const R_attr_memtagMode : Int32 = 16844324

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#menuCategory>
pub const R_attr_menuCategory : Int32 = 16843230

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#mimeGroup>
pub const R_attr_mimeGroup : Int32 = 16844309

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#mimeType>
pub const R_attr_mimeType : Int32 = 16842790

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#min>
pub const R_attr_min : Int32 = 16844089

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#minAspectRatio>
pub const R_attr_minAspectRatio : Int32 = 16844187

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#minDate>
pub const R_attr_minDate : Int32 = 16843583

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#minEms>
pub const R_attr_minEms : Int32 = 16843098

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#minHeight>
pub const R_attr_minHeight : Int32 = 16843072

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#minLevel>
pub const R_attr_minLevel : Int32 = 16843185

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#minLines>
pub const R_attr_minLines : Int32 = 16843094

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#minResizeHeight>
pub const R_attr_minResizeHeight : Int32 = 16843670

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#minResizeWidth>
pub const R_attr_minResizeWidth : Int32 = 16843669

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#minSdkVersion>
pub const R_attr_minSdkVersion : Int32 = 16843276

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#minWidth>
pub const R_attr_minWidth : Int32 = 16843071

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#minimumHorizontalAngle>
pub const R_attr_minimumHorizontalAngle : Int32 = 16843901

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#minimumVerticalAngle>
pub const R_attr_minimumVerticalAngle : Int32 = 16843902

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#mipMap>
pub const R_attr_mipMap : Int32 = 16843725

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#mirrorForRtl>
pub const R_attr_mirrorForRtl : Int32 = 16843726

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#mode>
pub const R_attr_mode : Int32 = 16843134

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#moreIcon>
pub const R_attr_moreIcon : Int32 = 16843061

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#multiArch>
pub const R_attr_multiArch : Int32 = 16843918

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#multiprocess>
pub const R_attr_multiprocess : Int32 = 16842771

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#name>
pub const R_attr_name : Int32 = 16842755

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#nativeHeapZeroInitialized>
pub const R_attr_nativeHeapZeroInitialized : Int32 = 16844325

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#navigationBarColor>
pub const R_attr_navigationBarColor : Int32 = 16843858

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#navigationBarDividerColor>
pub const R_attr_navigationBarDividerColor : Int32 = 16844141

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#navigationContentDescription>
pub const R_attr_navigationContentDescription : Int32 = 16843969

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#navigationIcon>
pub const R_attr_navigationIcon : Int32 = 16843968

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#navigationMode>
pub const R_attr_navigationMode : Int32 = 16843471

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#negativeButtonText>
pub const R_attr_negativeButtonText : Int32 = 16843254

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#nestedScrollingEnabled>
pub const R_attr_nestedScrollingEnabled : Int32 = 16843830

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#networkSecurityConfig>
pub const R_attr_networkSecurityConfig : Int32 = 16844071

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#nextClusterForward>
pub const R_attr_nextClusterForward : Int32 = 16844098

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#nextFocusDown>
pub const R_attr_nextFocusDown : Int32 = 16842980

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#nextFocusForward>
pub const R_attr_nextFocusForward : Int32 = 16843580

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#nextFocusLeft>
pub const R_attr_nextFocusLeft : Int32 = 16842977

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#nextFocusRight>
pub const R_attr_nextFocusRight : Int32 = 16842978

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#nextFocusUp>
pub const R_attr_nextFocusUp : Int32 = 16842979

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#noHistory>
pub const R_attr_noHistory : Int32 = 16843309

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#nonInteractiveUiTimeout>
pub const R_attr_nonInteractiveUiTimeout : Int32 = 16844175

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#normalScreens>
pub const R_attr_normalScreens : Int32 = 16843397

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#notificationTimeout>
pub const R_attr_notificationTimeout : Int32 = 16843651

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#numColumns>
pub const R_attr_numColumns : Int32 = 16843032

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#numStars>
pub const R_attr_numStars : Int32 = 16843076

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#numberPickerStyle>
pub const R_attr_numberPickerStyle : Int32 = 16844068

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#numbersBackgroundColor>
pub const R_attr_numbersBackgroundColor : Int32 = 16843938

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#numbersInnerTextColor>
pub const R_attr_numbersInnerTextColor : Int32 = 16844001

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#numbersSelectorColor>
pub const R_attr_numbersSelectorColor : Int32 = 16843939

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#numbersTextColor>
pub const R_attr_numbersTextColor : Int32 = 16843937

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#numeric>
pub const R_attr_numeric : Int32 = 16843109

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#numericModifiers>
pub const R_attr_numericModifiers : Int32 = 16844111

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#numericShortcut>
pub const R_attr_numericShortcut : Int32 = 16843236

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#offset>
pub const R_attr_offset : Int32 = 16844052

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#onClick>
pub const R_attr_onClick : Int32 = 16843375

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#oneshot>
pub const R_attr_oneshot : Int32 = 16843159

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#opacity>
pub const R_attr_opacity : Int32 = 16843550

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#opticalInsetBottom>
pub const R_attr_opticalInsetBottom : Int32 = 16844171

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#opticalInsetLeft>
pub const R_attr_opticalInsetLeft : Int32 = 16844168

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#opticalInsetRight>
pub const R_attr_opticalInsetRight : Int32 = 16844170

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#opticalInsetTop>
pub const R_attr_opticalInsetTop : Int32 = 16844169

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#order>
pub const R_attr_order : Int32 = 16843242

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#orderInCategory>
pub const R_attr_orderInCategory : Int32 = 16843231

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#ordering>
pub const R_attr_ordering : Int32 = 16843490

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#orderingFromXml>
pub const R_attr_orderingFromXml : Int32 = 16843239

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#orientation>
pub const R_attr_orientation : Int32 = 16842948

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#outAnimation>
pub const R_attr_outAnimation : Int32 = 16843128

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#outlineAmbientShadowColor>
pub const R_attr_outlineAmbientShadowColor : Int32 = 16844162

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#outlineProvider>
pub const R_attr_outlineProvider : Int32 = 16843960

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#outlineSpotShadowColor>
pub const R_attr_outlineSpotShadowColor : Int32 = 16844161

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#overScrollFooter>
pub const R_attr_overScrollFooter : Int32 = 16843459

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#overScrollHeader>
pub const R_attr_overScrollHeader : Int32 = 16843458

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#overScrollMode>
pub const R_attr_overScrollMode : Int32 = 16843457

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#overlapAnchor>
pub const R_attr_overlapAnchor : Int32 = 16843874

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#overridesImplicitlyEnabledSubtype>
pub const R_attr_overridesImplicitlyEnabledSubtype : Int32 = 16843682

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#packageNames>
pub const R_attr_packageNames : Int32 = 16843649

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#packageType>
pub const R_attr_packageType : Int32 = 16844167

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#padding>
pub const R_attr_padding : Int32 = 16842965

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#paddingBottom>
pub const R_attr_paddingBottom : Int32 = 16842969

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#paddingEnd>
pub const R_attr_paddingEnd : Int32 = 16843700

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#paddingHorizontal>
pub const R_attr_paddingHorizontal : Int32 = 16844093

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#paddingLeft>
pub const R_attr_paddingLeft : Int32 = 16842966

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#paddingMode>
pub const R_attr_paddingMode : Int32 = 16843863

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#paddingRight>
pub const R_attr_paddingRight : Int32 = 16842968

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#paddingStart>
pub const R_attr_paddingStart : Int32 = 16843699

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#paddingTop>
pub const R_attr_paddingTop : Int32 = 16842967

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#paddingVertical>
pub const R_attr_paddingVertical : Int32 = 16844094

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#panelBackground>
pub const R_attr_panelBackground : Int32 = 16842846

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#panelColorBackground>
pub const R_attr_panelColorBackground : Int32 = 16842849

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#panelColorForeground>
pub const R_attr_panelColorForeground : Int32 = 16842848

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#panelFullBackground>
pub const R_attr_panelFullBackground : Int32 = 16842847

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#panelTextAppearance>
pub const R_attr_panelTextAppearance : Int32 = 16842850

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#parentActivityName>
pub const R_attr_parentActivityName : Int32 = 16843687

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#password>
pub const R_attr_password : Int32 = 16843100

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#passwordsActivity>
pub const R_attr_passwordsActivity : Int32 = 16844351

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#path>
pub const R_attr_path : Int32 = 16842794

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#pathAdvancedPattern>
pub const R_attr_pathAdvancedPattern : Int32 = 16844320

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#pathData>
pub const R_attr_pathData : Int32 = 16843781

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#pathPattern>
pub const R_attr_pathPattern : Int32 = 16842796

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#pathPrefix>
pub const R_attr_pathPrefix : Int32 = 16842795

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#pathSuffix>
pub const R_attr_pathSuffix : Int32 = 16844318

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#patternPathData>
pub const R_attr_patternPathData : Int32 = 16843978

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#permission>
pub const R_attr_permission : Int32 = 16842758

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#permissionFlags>
pub const R_attr_permissionFlags : Int32 = 16843719

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#permissionGroup>
pub const R_attr_permissionGroup : Int32 = 16842762

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#permissionGroupFlags>
pub const R_attr_permissionGroupFlags : Int32 = 16843717

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#persistableMode>
pub const R_attr_persistableMode : Int32 = 16843821

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#persistent>
pub const R_attr_persistent : Int32 = 16842765

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#persistentDrawingCache>
pub const R_attr_persistentDrawingCache : Int32 = 16842990

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#persistentWhenFeatureAvailable>
pub const R_attr_persistentWhenFeatureAvailable : Int32 = 16844131

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#phoneNumber>
pub const R_attr_phoneNumber : Int32 = 16843111

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#physicalKeyboardHintLanguageTag>
pub const R_attr_physicalKeyboardHintLanguageTag : Int32 = 16844411

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#physicalKeyboardHintLayoutType>
pub const R_attr_physicalKeyboardHintLayoutType : Int32 = 16844412

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#pivotX>
pub const R_attr_pivotX : Int32 = 16843189

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#pivotY>
pub const R_attr_pivotY : Int32 = 16843190

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#pointerIcon>
pub const R_attr_pointerIcon : Int32 = 16844041

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#popupAnimationStyle>
pub const R_attr_popupAnimationStyle : Int32 = 16843465

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#popupBackground>
pub const R_attr_popupBackground : Int32 = 16843126

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#popupCharacters>
pub const R_attr_popupCharacters : Int32 = 16843332

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#popupElevation>
pub const R_attr_popupElevation : Int32 = 16843916

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#popupEnterTransition>
pub const R_attr_popupEnterTransition : Int32 = 16844063

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#popupExitTransition>
pub const R_attr_popupExitTransition : Int32 = 16844064

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#popupKeyboard>
pub const R_attr_popupKeyboard : Int32 = 16843331

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#popupLayout>
pub const R_attr_popupLayout : Int32 = 16843323

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#popupMenuStyle>
pub const R_attr_popupMenuStyle : Int32 = 16843520

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#popupTheme>
pub const R_attr_popupTheme : Int32 = 16843945

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#popupWindowStyle>
pub const R_attr_popupWindowStyle : Int32 = 16842870

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#port>
pub const R_attr_port : Int32 = 16842793

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#positiveButtonText>
pub const R_attr_positiveButtonText : Int32 = 16843253

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#preferKeepClear>
pub const R_attr_preferKeepClear : Int32 = 16844381

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#preferMinimalPostProcessing>
pub const R_attr_preferMinimalPostProcessing : Int32 = 16844300

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#preferenceCategoryStyle>
pub const R_attr_preferenceCategoryStyle : Int32 = 16842892

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#preferenceFragmentStyle>
pub const R_attr_preferenceFragmentStyle : Int32 = 16844038

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#preferenceInformationStyle>
pub const R_attr_preferenceInformationStyle : Int32 = 16842893

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#preferenceLayoutChild>
pub const R_attr_preferenceLayoutChild : Int32 = 16842900

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#preferenceScreenStyle>
pub const R_attr_preferenceScreenStyle : Int32 = 16842891

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#preferenceStyle>
pub const R_attr_preferenceStyle : Int32 = 16842894

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#presentationTheme>
pub const R_attr_presentationTheme : Int32 = 16843712

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#preserveLegacyExternalStorage>
pub const R_attr_preserveLegacyExternalStorage : Int32 = 16844308

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#previewImage>
pub const R_attr_previewImage : Int32 = 16843482

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#previewLayout>
pub const R_attr_previewLayout : Int32 = 16844327

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#primaryContentAlpha>
pub const R_attr_primaryContentAlpha : Int32 = 16844114

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#priority>
pub const R_attr_priority : Int32 = 16842780

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#privateImeOptions>
pub const R_attr_privateImeOptions : Int32 = 16843299

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#process>
pub const R_attr_process : Int32 = 16842769

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progress>
pub const R_attr_progress : Int32 = 16843063

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressBackgroundTint>
pub const R_attr_progressBackgroundTint : Int32 = 16843877

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressBackgroundTintMode>
pub const R_attr_progressBackgroundTintMode : Int32 = 16843878

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarPadding>
pub const R_attr_progressBarPadding : Int32 = 16843545

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyle>
pub const R_attr_progressBarStyle : Int32 = 16842871

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleHorizontal>
pub const R_attr_progressBarStyleHorizontal : Int32 = 16842872

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleInverse>
pub const R_attr_progressBarStyleInverse : Int32 = 16843399

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleLarge>
pub const R_attr_progressBarStyleLarge : Int32 = 16842874

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleLargeInverse>
pub const R_attr_progressBarStyleLargeInverse : Int32 = 16843401

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleSmall>
pub const R_attr_progressBarStyleSmall : Int32 = 16842873

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleSmallInverse>
pub const R_attr_progressBarStyleSmallInverse : Int32 = 16843400

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressBarStyleSmallTitle>
pub const R_attr_progressBarStyleSmallTitle : Int32 = 16843279

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressDrawable>
pub const R_attr_progressDrawable : Int32 = 16843068

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressTint>
pub const R_attr_progressTint : Int32 = 16843875

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#progressTintMode>
pub const R_attr_progressTintMode : Int32 = 16843876

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#prompt>
pub const R_attr_prompt : Int32 = 16843131

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#propertyName>
pub const R_attr_propertyName : Int32 = 16843489

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#propertyXName>
pub const R_attr_propertyXName : Int32 = 16843892

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#propertyYName>
pub const R_attr_propertyYName : Int32 = 16843893

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#protectionLevel>
pub const R_attr_protectionLevel : Int32 = 16842761

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#publicKey>
pub const R_attr_publicKey : Int32 = 16843686

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#query>
pub const R_attr_query : Int32 = 16844431

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#queryActionMsg>
pub const R_attr_queryActionMsg : Int32 = 16843227

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#queryAdvancedPattern>
pub const R_attr_queryAdvancedPattern : Int32 = 16844434

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#queryAfterZeroResults>
pub const R_attr_queryAfterZeroResults : Int32 = 16843394

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#queryBackground>
pub const R_attr_queryBackground : Int32 = 16843911

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#queryHint>
pub const R_attr_queryHint : Int32 = 16843608

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#queryPattern>
pub const R_attr_queryPattern : Int32 = 16844433

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#queryPrefix>
pub const R_attr_queryPrefix : Int32 = 16844432

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#querySuffix>
pub const R_attr_querySuffix : Int32 = 16844435

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#quickContactBadgeStyleSmallWindowLarge>
pub const R_attr_quickContactBadgeStyleSmallWindowLarge : Int32 = 16843443

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#quickContactBadgeStyleSmallWindowMedium>
pub const R_attr_quickContactBadgeStyleSmallWindowMedium : Int32 = 16843442

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#quickContactBadgeStyleSmallWindowSmall>
pub const R_attr_quickContactBadgeStyleSmallWindowSmall : Int32 = 16843441

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#quickContactBadgeStyleWindowLarge>
pub const R_attr_quickContactBadgeStyleWindowLarge : Int32 = 16843440

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#quickContactBadgeStyleWindowMedium>
pub const R_attr_quickContactBadgeStyleWindowMedium : Int32 = 16843439

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#quickContactBadgeStyleWindowSmall>
pub const R_attr_quickContactBadgeStyleWindowSmall : Int32 = 16843438

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#radioButtonStyle>
pub const R_attr_radioButtonStyle : Int32 = 16842878

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#radius>
pub const R_attr_radius : Int32 = 16843176

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#rating>
pub const R_attr_rating : Int32 = 16843077

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#ratingBarStyle>
pub const R_attr_ratingBarStyle : Int32 = 16842876

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#ratingBarStyleIndicator>
pub const R_attr_ratingBarStyleIndicator : Int32 = 16843280

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#ratingBarStyleSmall>
pub const R_attr_ratingBarStyleSmall : Int32 = 16842877

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#readPermission>
pub const R_attr_readPermission : Int32 = 16842759

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#recognitionService>
pub const R_attr_recognitionService : Int32 = 16843932

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#recreateOnConfigChanges>
pub const R_attr_recreateOnConfigChanges : Int32 = 16844103

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#recycleEnabled>
pub const R_attr_recycleEnabled : Int32 = 16844121

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#relinquishTaskIdentity>
pub const R_attr_relinquishTaskIdentity : Int32 = 16843894

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#reparent>
pub const R_attr_reparent : Int32 = 16843964

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#reparentWithOverlay>
pub const R_attr_reparentWithOverlay : Int32 = 16843965

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#repeatCount>
pub const R_attr_repeatCount : Int32 = 16843199

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#repeatMode>
pub const R_attr_repeatMode : Int32 = 16843200

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#reqFiveWayNav>
pub const R_attr_reqFiveWayNav : Int32 = 16843314

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#reqHardKeyboard>
pub const R_attr_reqHardKeyboard : Int32 = 16843305

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#reqKeyboardType>
pub const R_attr_reqKeyboardType : Int32 = 16843304

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#reqNavigation>
pub const R_attr_reqNavigation : Int32 = 16843306

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#reqTouchScreen>
pub const R_attr_reqTouchScreen : Int32 = 16843303

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#requestLegacyExternalStorage>
pub const R_attr_requestLegacyExternalStorage : Int32 = 16844291

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#requestRawExternalStorageAccess>
pub const R_attr_requestRawExternalStorageAccess : Int32 = 16844357

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#requireContentUriPermissionFromCaller>
pub const R_attr_requireContentUriPermissionFromCaller : Int32 = 16844443

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#requireDeviceScreenOn>
pub const R_attr_requireDeviceScreenOn : Int32 = 16844317

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#requireDeviceUnlock>
pub const R_attr_requireDeviceUnlock : Int32 = 16843756

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#required>
pub const R_attr_required : Int32 = 16843406

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#requiredAccountType>
pub const R_attr_requiredAccountType : Int32 = 16843734

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#requiredDisplayCategory>
pub const R_attr_requiredDisplayCategory : Int32 = 16844409

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#requiredFeature>
pub const R_attr_requiredFeature : Int32 = 16844116

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#requiredForAllUsers>
pub const R_attr_requiredForAllUsers : Int32 = 16843728

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#requiredNotFeature>
pub const R_attr_requiredNotFeature : Int32 = 16844117

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#requiredSplitTypes>
pub const R_attr_requiredSplitTypes : Int32 = 16844366

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#requiresFadingEdge>
pub const R_attr_requiresFadingEdge : Int32 = 16843685

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#requiresSmallestWidthDp>
pub const R_attr_requiresSmallestWidthDp : Int32 = 16843620

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#resetEnabledSettingsOnAppDataCleared>
pub const R_attr_resetEnabledSettingsOnAppDataCleared : Int32 = 16844370

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#resizeClip>
pub const R_attr_resizeClip : Int32 = 16843983

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#resizeMode>
pub const R_attr_resizeMode : Int32 = 16843619

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#resizeable>
pub const R_attr_resizeable : Int32 = 16843405

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#resizeableActivity>
pub const R_attr_resizeableActivity : Int32 = 16844022

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#resource>
pub const R_attr_resource : Int32 = 16842789

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#resourcesMap>
pub const R_attr_resourcesMap : Int32 = 16844297

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#restoreAnyVersion>
pub const R_attr_restoreAnyVersion : Int32 = 16843450

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#restoreNeedsApplication>
pub const R_attr_restoreNeedsApplication : Int32 = 16843421

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#restrictedAccountType>
pub const R_attr_restrictedAccountType : Int32 = 16843733

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#restrictionType>
pub const R_attr_restrictionType : Int32 = 16843923

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#resumeWhilePausing>
pub const R_attr_resumeWhilePausing : Int32 = 16843954

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#reversible>
pub const R_attr_reversible : Int32 = 16843851

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#revisionCode>
pub const R_attr_revisionCode : Int32 = 16843989

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#right>
pub const R_attr_right : Int32 = 16843183

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#ringtonePreferenceStyle>
pub const R_attr_ringtonePreferenceStyle : Int32 = 16842899

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#ringtoneType>
pub const R_attr_ringtoneType : Int32 = 16843257

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#rollbackDataPolicy>
pub const R_attr_rollbackDataPolicy : Int32 = 16844311

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#rotation>
pub const R_attr_rotation : Int32 = 16843558

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#rotationAnimation>
pub const R_attr_rotationAnimation : Int32 = 16844090

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#rotationX>
pub const R_attr_rotationX : Int32 = 16843559

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#rotationY>
pub const R_attr_rotationY : Int32 = 16843560

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#roundIcon>
pub const R_attr_roundIcon : Int32 = 16844076

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#rowCount>
pub const R_attr_rowCount : Int32 = 16843637

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#rowDelay>
pub const R_attr_rowDelay : Int32 = 16843216

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#rowEdgeFlags>
pub const R_attr_rowEdgeFlags : Int32 = 16843329

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#rowHeight>
pub const R_attr_rowHeight : Int32 = 16843058

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#rowOrderPreserved>
pub const R_attr_rowOrderPreserved : Int32 = 16843638

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#saveEnabled>
pub const R_attr_saveEnabled : Int32 = 16842983

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scaleGravity>
pub const R_attr_scaleGravity : Int32 = 16843262

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scaleHeight>
pub const R_attr_scaleHeight : Int32 = 16843261

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scaleType>
pub const R_attr_scaleType : Int32 = 16843037

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scaleWidth>
pub const R_attr_scaleWidth : Int32 = 16843260

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scaleX>
pub const R_attr_scaleX : Int32 = 16843556

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scaleY>
pub const R_attr_scaleY : Int32 = 16843557

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scheme>
pub const R_attr_scheme : Int32 = 16842791

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#screenDensity>
pub const R_attr_screenDensity : Int32 = 16843467

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#screenOrientation>
pub const R_attr_screenOrientation : Int32 = 16842782

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#screenReaderFocusable>
pub const R_attr_screenReaderFocusable : Int32 = 16844148

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#screenSize>
pub const R_attr_screenSize : Int32 = 16843466

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollHorizontally>
pub const R_attr_scrollHorizontally : Int32 = 16843099

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollIndicators>
pub const R_attr_scrollIndicators : Int32 = 16844006

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollViewStyle>
pub const R_attr_scrollViewStyle : Int32 = 16842880

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollX>
pub const R_attr_scrollX : Int32 = 16842962

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollY>
pub const R_attr_scrollY : Int32 = 16842963

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarAlwaysDrawHorizontalTrack>
pub const R_attr_scrollbarAlwaysDrawHorizontalTrack : Int32 = 16842856

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarAlwaysDrawVerticalTrack>
pub const R_attr_scrollbarAlwaysDrawVerticalTrack : Int32 = 16842857

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarDefaultDelayBeforeFade>
pub const R_attr_scrollbarDefaultDelayBeforeFade : Int32 = 16843433

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarFadeDuration>
pub const R_attr_scrollbarFadeDuration : Int32 = 16843432

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarSize>
pub const R_attr_scrollbarSize : Int32 = 16842851

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarStyle>
pub const R_attr_scrollbarStyle : Int32 = 16842879

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarThumbHorizontal>
pub const R_attr_scrollbarThumbHorizontal : Int32 = 16842852

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarThumbVertical>
pub const R_attr_scrollbarThumbVertical : Int32 = 16842853

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarTrackHorizontal>
pub const R_attr_scrollbarTrackHorizontal : Int32 = 16842854

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbarTrackVertical>
pub const R_attr_scrollbarTrackVertical : Int32 = 16842855

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollbars>
pub const R_attr_scrollbars : Int32 = 16842974

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#scrollingCache>
pub const R_attr_scrollingCache : Int32 = 16843006

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#searchButtonText>
pub const R_attr_searchButtonText : Int32 = 16843269

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#searchHintIcon>
pub const R_attr_searchHintIcon : Int32 = 16843988

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#searchIcon>
pub const R_attr_searchIcon : Int32 = 16843907

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#searchMode>
pub const R_attr_searchMode : Int32 = 16843221

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#searchResultHighlightColor>
pub const R_attr_searchResultHighlightColor : Int32 = 16844418

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#searchSettingsDescription>
pub const R_attr_searchSettingsDescription : Int32 = 16843402

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#searchSuggestAuthority>
pub const R_attr_searchSuggestAuthority : Int32 = 16843222

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#searchSuggestIntentAction>
pub const R_attr_searchSuggestIntentAction : Int32 = 16843225

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#searchSuggestIntentData>
pub const R_attr_searchSuggestIntentData : Int32 = 16843226

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#searchSuggestPath>
pub const R_attr_searchSuggestPath : Int32 = 16843223

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#searchSuggestSelection>
pub const R_attr_searchSuggestSelection : Int32 = 16843224

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#searchSuggestThreshold>
pub const R_attr_searchSuggestThreshold : Int32 = 16843373

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#searchViewStyle>
pub const R_attr_searchViewStyle : Int32 = 16843904

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#secondaryContentAlpha>
pub const R_attr_secondaryContentAlpha : Int32 = 16844115

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#secondaryProgress>
pub const R_attr_secondaryProgress : Int32 = 16843064

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#secondaryProgressTint>
pub const R_attr_secondaryProgressTint : Int32 = 16843879

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#secondaryProgressTintMode>
pub const R_attr_secondaryProgressTintMode : Int32 = 16843880

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#secureElementName>
pub const R_attr_secureElementName : Int32 = 16844290

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#seekBarStyle>
pub const R_attr_seekBarStyle : Int32 = 16842875

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#segmentedButtonStyle>
pub const R_attr_segmentedButtonStyle : Int32 = 16843568

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#selectAllOnFocus>
pub const R_attr_selectAllOnFocus : Int32 = 16843102

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#selectable>
pub const R_attr_selectable : Int32 = 16843238

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#selectableAsDefault>
pub const R_attr_selectableAsDefault : Int32 = 16844352

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#selectableItemBackground>
pub const R_attr_selectableItemBackground : Int32 = 16843534

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#selectableItemBackgroundBorderless>
pub const R_attr_selectableItemBackgroundBorderless : Int32 = 16843868

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#selectedDateVerticalBar>
pub const R_attr_selectedDateVerticalBar : Int32 = 16843591

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#selectedWeekBackgroundColor>
pub const R_attr_selectedWeekBackgroundColor : Int32 = 16843586

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#selectionDividerHeight>
pub const R_attr_selectionDividerHeight : Int32 = 16844184

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#sessionService>
pub const R_attr_sessionService : Int32 = 16843837

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#settingsActivity>
pub const R_attr_settingsActivity : Int32 = 16843301

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#settingsSliceUri>
pub const R_attr_settingsSliceUri : Int32 = 16844179

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#settingsSubtitle>
pub const R_attr_settingsSubtitle : Int32 = 16844422

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#setupActivity>
pub const R_attr_setupActivity : Int32 = 16843766

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shadowColor>
pub const R_attr_shadowColor : Int32 = 16843105

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shadowDx>
pub const R_attr_shadowDx : Int32 = 16843106

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shadowDy>
pub const R_attr_shadowDy : Int32 = 16843107

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shadowRadius>
pub const R_attr_shadowRadius : Int32 = 16843108

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shape>
pub const R_attr_shape : Int32 = 16843162

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shareInterpolator>
pub const R_attr_shareInterpolator : Int32 = 16843195

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#sharedUserId>
pub const R_attr_sharedUserId : Int32 = 16842763

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#sharedUserLabel>
pub const R_attr_sharedUserLabel : Int32 = 16843361

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#sharedUserMaxSdkVersion>
pub const R_attr_sharedUserMaxSdkVersion : Int32 = 16844365

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shell>
pub const R_attr_shell : Int32 = 16844180

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shiftDrawingOffsetForStartOverhang>
pub const R_attr_shiftDrawingOffsetForStartOverhang : Int32 = 16844450

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shortcutDisabledMessage>
pub const R_attr_shortcutDisabledMessage : Int32 = 16844075

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shortcutId>
pub const R_attr_shortcutId : Int32 = 16844072

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shortcutLongLabel>
pub const R_attr_shortcutLongLabel : Int32 = 16844074

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shortcutShortLabel>
pub const R_attr_shortcutShortLabel : Int32 = 16844073

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shouldDefaultToObserveMode>
pub const R_attr_shouldDefaultToObserveMode : Int32 = 16844448

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shouldDisableView>
pub const R_attr_shouldDisableView : Int32 = 16843246

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shouldUseDefaultUnfoldTransition>
pub const R_attr_shouldUseDefaultUnfoldTransition : Int32 = 16844364

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#showAsAction>
pub const R_attr_showAsAction : Int32 = 16843481

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#showBackdrop>
pub const R_attr_showBackdrop : Int32 = 16844380

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#showClockAndComplications>
pub const R_attr_showClockAndComplications : Int32 = 16844372

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#showDefault>
pub const R_attr_showDefault : Int32 = 16843258

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#showDividers>
pub const R_attr_showDividers : Int32 = 16843561

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#showForAllUsers>
pub const R_attr_showForAllUsers : Int32 = 16844015

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#showInInputMethodPicker>
pub const R_attr_showInInputMethodPicker : Int32 = 16844360

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#showMetadataInPreview>
pub const R_attr_showMetadataInPreview : Int32 = 16844079

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#showOnLockScreen>
pub const R_attr_showOnLockScreen : Int32 = 16843721

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#showSilent>
pub const R_attr_showSilent : Int32 = 16843259

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#showText>
pub const R_attr_showText : Int32 = 16843949

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#showWeekNumber>
pub const R_attr_showWeekNumber : Int32 = 16843582

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#showWhenLocked>
pub const R_attr_showWhenLocked : Int32 = 16844137

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shownWeekCount>
pub const R_attr_shownWeekCount : Int32 = 16843585

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#shrinkColumns>
pub const R_attr_shrinkColumns : Int32 = 16843082

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#singleLine>
pub const R_attr_singleLine : Int32 = 16843101

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#singleLineTitle>
pub const R_attr_singleLineTitle : Int32 = 16844124

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#singleUser>
pub const R_attr_singleUser : Int32 = 16843711

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#slideEdge>
pub const R_attr_slideEdge : Int32 = 16843824

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#smallIcon>
pub const R_attr_smallIcon : Int32 = 16843422

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#smallScreens>
pub const R_attr_smallScreens : Int32 = 16843396

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#smoothScrollbar>
pub const R_attr_smoothScrollbar : Int32 = 16843313

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#soundEffectsEnabled>
pub const R_attr_soundEffectsEnabled : Int32 = 16843285

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#spacing>
pub const R_attr_spacing : Int32 = 16843027

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#spinnerDropDownItemStyle>
pub const R_attr_spinnerDropDownItemStyle : Int32 = 16842887

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#spinnerItemStyle>
pub const R_attr_spinnerItemStyle : Int32 = 16842889

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#spinnerMode>
pub const R_attr_spinnerMode : Int32 = 16843505

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#spinnerStyle>
pub const R_attr_spinnerStyle : Int32 = 16842881

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#spinnersShown>
pub const R_attr_spinnersShown : Int32 = 16843595

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#splashScreenTheme>
pub const R_attr_splashScreenTheme : Int32 = 16844337

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#splitMotionEvents>
pub const R_attr_splitMotionEvents : Int32 = 16843503

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#splitName>
pub const R_attr_splitName : Int32 = 16844105

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#splitTrack>
pub const R_attr_splitTrack : Int32 = 16843852

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#splitTypes>
pub const R_attr_splitTypes : Int32 = 16844367

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#spotShadowAlpha>
pub const R_attr_spotShadowAlpha : Int32 = 16843967

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#src>
pub const R_attr_src : Int32 = 16843033

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#ssp>
pub const R_attr_ssp : Int32 = 16843747

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#sspAdvancedPattern>
pub const R_attr_sspAdvancedPattern : Int32 = 16844321

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#sspPattern>
pub const R_attr_sspPattern : Int32 = 16843749

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#sspPrefix>
pub const R_attr_sspPrefix : Int32 = 16843748

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#sspSuffix>
pub const R_attr_sspSuffix : Int32 = 16844319

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#stackFromBottom>
pub const R_attr_stackFromBottom : Int32 = 16843005

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#stackViewStyle>
pub const R_attr_stackViewStyle : Int32 = 16843838

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#starStyle>
pub const R_attr_starStyle : Int32 = 16842882

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#start>
pub const R_attr_start : Int32 = 16843995

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#startColor>
pub const R_attr_startColor : Int32 = 16843165

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#startDelay>
pub const R_attr_startDelay : Int32 = 16843746

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#startOffset>
pub const R_attr_startOffset : Int32 = 16843198

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#startX>
pub const R_attr_startX : Int32 = 16844048

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#startY>
pub const R_attr_startY : Int32 = 16844049

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#startYear>
pub const R_attr_startYear : Int32 = 16843132

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#stateListAnimator>
pub const R_attr_stateListAnimator : Int32 = 16843848

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#stateNotNeeded>
pub const R_attr_stateNotNeeded : Int32 = 16842774

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_above_anchor>
pub const R_attr_state_above_anchor : Int32 = 16842922

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_accelerated>
pub const R_attr_state_accelerated : Int32 = 16843547

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_activated>
pub const R_attr_state_activated : Int32 = 16843518

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_active>
pub const R_attr_state_active : Int32 = 16842914

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_checkable>
pub const R_attr_state_checkable : Int32 = 16842911

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_checked>
pub const R_attr_state_checked : Int32 = 16842912

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_drag_can_accept>
pub const R_attr_state_drag_can_accept : Int32 = 16843624

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_drag_hovered>
pub const R_attr_state_drag_hovered : Int32 = 16843625

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_empty>
pub const R_attr_state_empty : Int32 = 16842921

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_enabled>
pub const R_attr_state_enabled : Int32 = 16842910

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_expanded>
pub const R_attr_state_expanded : Int32 = 16842920

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_first>
pub const R_attr_state_first : Int32 = 16842916

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_focused>
pub const R_attr_state_focused : Int32 = 16842908

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_hovered>
pub const R_attr_state_hovered : Int32 = 16843623

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_last>
pub const R_attr_state_last : Int32 = 16842918

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_long_pressable>
pub const R_attr_state_long_pressable : Int32 = 16843324

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_middle>
pub const R_attr_state_middle : Int32 = 16842917

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_multiline>
pub const R_attr_state_multiline : Int32 = 16843597

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_pressed>
pub const R_attr_state_pressed : Int32 = 16842919

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_selected>
pub const R_attr_state_selected : Int32 = 16842913

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_single>
pub const R_attr_state_single : Int32 = 16842915

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#state_window_focused>
pub const R_attr_state_window_focused : Int32 = 16842909

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#staticWallpaperPreview>
pub const R_attr_staticWallpaperPreview : Int32 = 16843569

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#statusBarColor>
pub const R_attr_statusBarColor : Int32 = 16843857

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#stepSize>
pub const R_attr_stepSize : Int32 = 16843078

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#stopWithTask>
pub const R_attr_stopWithTask : Int32 = 16843626

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#streamType>
pub const R_attr_streamType : Int32 = 16843273

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#stretchColumns>
pub const R_attr_stretchColumns : Int32 = 16843081

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#stretchMode>
pub const R_attr_stretchMode : Int32 = 16843030

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#strokeAlpha>
pub const R_attr_strokeAlpha : Int32 = 16843979

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#strokeColor>
pub const R_attr_strokeColor : Int32 = 16843782

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#strokeLineCap>
pub const R_attr_strokeLineCap : Int32 = 16843787

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#strokeLineJoin>
pub const R_attr_strokeLineJoin : Int32 = 16843788

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#strokeMiterLimit>
pub const R_attr_strokeMiterLimit : Int32 = 16843789

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#strokeWidth>
pub const R_attr_strokeWidth : Int32 = 16843783

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#stylusHandwritingSettingsActivity>
pub const R_attr_stylusHandwritingSettingsActivity : Int32 = 16844420

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#subMenuArrow>
pub const R_attr_subMenuArrow : Int32 = 16844019

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#submitBackground>
pub const R_attr_submitBackground : Int32 = 16843912

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#subtitle>
pub const R_attr_subtitle : Int32 = 16843473

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#subtitleTextAppearance>
pub const R_attr_subtitleTextAppearance : Int32 = 16843823

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#subtitleTextColor>
pub const R_attr_subtitleTextColor : Int32 = 16844004

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#subtitleTextStyle>
pub const R_attr_subtitleTextStyle : Int32 = 16843513

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#subtypeExtraValue>
pub const R_attr_subtypeExtraValue : Int32 = 16843674

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#subtypeId>
pub const R_attr_subtypeId : Int32 = 16843713

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#subtypeLocale>
pub const R_attr_subtypeLocale : Int32 = 16843673

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#suggestActionMsg>
pub const R_attr_suggestActionMsg : Int32 = 16843228

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#suggestActionMsgColumn>
pub const R_attr_suggestActionMsgColumn : Int32 = 16843229

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#suggestionRowLayout>
pub const R_attr_suggestionRowLayout : Int32 = 16843910

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#summary>
pub const R_attr_summary : Int32 = 16843241

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#summaryColumn>
pub const R_attr_summaryColumn : Int32 = 16843426

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#summaryOff>
pub const R_attr_summaryOff : Int32 = 16843248

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#summaryOn>
pub const R_attr_summaryOn : Int32 = 16843247

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportedTypes>
pub const R_attr_supportedTypes : Int32 = 16844369

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsAssist>
pub const R_attr_supportsAssist : Int32 = 16844016

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsBatteryGameMode>
pub const R_attr_supportsBatteryGameMode : Int32 = 16844374

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsConnectionlessStylusHandwriting>
pub const R_attr_supportsConnectionlessStylusHandwriting : Int32 = 16844447

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsInlineSuggestions>
pub const R_attr_supportsInlineSuggestions : Int32 = 16844301

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsInlineSuggestionsWithTouchExploration>
pub const R_attr_supportsInlineSuggestionsWithTouchExploration : Int32 = 16844397

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsLaunchVoiceAssistFromKeyguard>
pub const R_attr_supportsLaunchVoiceAssistFromKeyguard : Int32 = 16844017

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsLocalInteraction>
pub const R_attr_supportsLocalInteraction : Int32 = 16844047

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsMultipleDisplays>
pub const R_attr_supportsMultipleDisplays : Int32 = 16844182

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsPerformanceGameMode>
pub const R_attr_supportsPerformanceGameMode : Int32 = 16844375

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsPictureInPicture>
pub const R_attr_supportsPictureInPicture : Int32 = 16844023

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsRtl>
pub const R_attr_supportsRtl : Int32 = 16843695

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsStylusHandwriting>
pub const R_attr_supportsStylusHandwriting : Int32 = 16844371

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsSwitchingToNextInputMethod>
pub const R_attr_supportsSwitchingToNextInputMethod : Int32 = 16843755

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#supportsUploading>
pub const R_attr_supportsUploading : Int32 = 16843419

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#suppressesSpellChecker>
pub const R_attr_suppressesSpellChecker : Int32 = 16844355

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#switchMinWidth>
pub const R_attr_switchMinWidth : Int32 = 16843632

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#switchPadding>
pub const R_attr_switchPadding : Int32 = 16843633

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#switchPreferenceStyle>
pub const R_attr_switchPreferenceStyle : Int32 = 16843629

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#switchStyle>
pub const R_attr_switchStyle : Int32 = 16843839

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#switchTextAppearance>
pub const R_attr_switchTextAppearance : Int32 = 16843630

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#switchTextOff>
pub const R_attr_switchTextOff : Int32 = 16843628

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#switchTextOn>
pub const R_attr_switchTextOn : Int32 = 16843627

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#syncable>
pub const R_attr_syncable : Int32 = 16842777

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#systemUserOnly>
pub const R_attr_systemUserOnly : Int32 = 16844429

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tabStripEnabled>
pub const R_attr_tabStripEnabled : Int32 = 16843453

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tabStripLeft>
pub const R_attr_tabStripLeft : Int32 = 16843451

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tabStripRight>
pub const R_attr_tabStripRight : Int32 = 16843452

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tabWidgetStyle>
pub const R_attr_tabWidgetStyle : Int32 = 16842883

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tag>
pub const R_attr_tag : Int32 = 16842961

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#targetActivity>
pub const R_attr_targetActivity : Int32 = 16843266

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#targetCellHeight>
pub const R_attr_targetCellHeight : Int32 = 16844341

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#targetCellWidth>
pub const R_attr_targetCellWidth : Int32 = 16844340

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#targetClass>
pub const R_attr_targetClass : Int32 = 16842799

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#targetDescriptions>
pub const R_attr_targetDescriptions : Int32 = 16843680

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#targetId>
pub const R_attr_targetId : Int32 = 16843740

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#targetName>
pub const R_attr_targetName : Int32 = 16843853

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#targetPackage>
pub const R_attr_targetPackage : Int32 = 16842785

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#targetProcesses>
pub const R_attr_targetProcesses : Int32 = 16844097

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#targetSandboxVersion>
pub const R_attr_targetSandboxVersion : Int32 = 16844108

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#targetSdkVersion>
pub const R_attr_targetSdkVersion : Int32 = 16843376

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#taskAffinity>
pub const R_attr_taskAffinity : Int32 = 16842770

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#taskCloseEnterAnimation>
pub const R_attr_taskCloseEnterAnimation : Int32 = 16842942

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#taskCloseExitAnimation>
pub const R_attr_taskCloseExitAnimation : Int32 = 16842943

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#taskOpenEnterAnimation>
pub const R_attr_taskOpenEnterAnimation : Int32 = 16842940

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#taskOpenExitAnimation>
pub const R_attr_taskOpenExitAnimation : Int32 = 16842941

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#taskToBackEnterAnimation>
pub const R_attr_taskToBackEnterAnimation : Int32 = 16842946

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#taskToBackExitAnimation>
pub const R_attr_taskToBackExitAnimation : Int32 = 16842947

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#taskToFrontEnterAnimation>
pub const R_attr_taskToFrontEnterAnimation : Int32 = 16842944

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#taskToFrontExitAnimation>
pub const R_attr_taskToFrontExitAnimation : Int32 = 16842945

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tension>
pub const R_attr_tension : Int32 = 16843370

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#testOnly>
pub const R_attr_testOnly : Int32 = 16843378

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#text>
pub const R_attr_text : Int32 = 16843087

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAlignment>
pub const R_attr_textAlignment : Int32 = 16843697

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAllCaps>
pub const R_attr_textAllCaps : Int32 = 16843660

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearance>
pub const R_attr_textAppearance : Int32 = 16842804

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceButton>
pub const R_attr_textAppearanceButton : Int32 = 16843271

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceInverse>
pub const R_attr_textAppearanceInverse : Int32 = 16842805

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceLarge>
pub const R_attr_textAppearanceLarge : Int32 = 16842816

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceLargeInverse>
pub const R_attr_textAppearanceLargeInverse : Int32 = 16842819

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceLargePopupMenu>
pub const R_attr_textAppearanceLargePopupMenu : Int32 = 16843521

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceListItem>
pub const R_attr_textAppearanceListItem : Int32 = 16843678

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceListItemSecondary>
pub const R_attr_textAppearanceListItemSecondary : Int32 = 16843826

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceListItemSmall>
pub const R_attr_textAppearanceListItemSmall : Int32 = 16843679

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceMedium>
pub const R_attr_textAppearanceMedium : Int32 = 16842817

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceMediumInverse>
pub const R_attr_textAppearanceMediumInverse : Int32 = 16842820

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearancePopupMenuHeader>
pub const R_attr_textAppearancePopupMenuHeader : Int32 = 16844034

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceSearchResultSubtitle>
pub const R_attr_textAppearanceSearchResultSubtitle : Int32 = 16843424

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceSearchResultTitle>
pub const R_attr_textAppearanceSearchResultTitle : Int32 = 16843425

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceSmall>
pub const R_attr_textAppearanceSmall : Int32 = 16842818

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceSmallInverse>
pub const R_attr_textAppearanceSmallInverse : Int32 = 16842821

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textAppearanceSmallPopupMenu>
pub const R_attr_textAppearanceSmallPopupMenu : Int32 = 16843522

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textCheckMark>
pub const R_attr_textCheckMark : Int32 = 16842822

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textCheckMarkInverse>
pub const R_attr_textCheckMarkInverse : Int32 = 16842823

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColor>
pub const R_attr_textColor : Int32 = 16842904

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorAlertDialogListItem>
pub const R_attr_textColorAlertDialogListItem : Int32 = 16843526

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorHighlight>
pub const R_attr_textColorHighlight : Int32 = 16842905

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorHighlightInverse>
pub const R_attr_textColorHighlightInverse : Int32 = 16843599

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorHint>
pub const R_attr_textColorHint : Int32 = 16842906

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorHintInverse>
pub const R_attr_textColorHintInverse : Int32 = 16842815

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorLink>
pub const R_attr_textColorLink : Int32 = 16842907

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorLinkInverse>
pub const R_attr_textColorLinkInverse : Int32 = 16843600

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorPrimary>
pub const R_attr_textColorPrimary : Int32 = 16842806

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorPrimaryDisableOnly>
pub const R_attr_textColorPrimaryDisableOnly : Int32 = 16842807

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorPrimaryInverse>
pub const R_attr_textColorPrimaryInverse : Int32 = 16842809

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorPrimaryInverseDisableOnly>
pub const R_attr_textColorPrimaryInverseDisableOnly : Int32 = 16843403

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorPrimaryInverseNoDisable>
pub const R_attr_textColorPrimaryInverseNoDisable : Int32 = 16842813

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorPrimaryNoDisable>
pub const R_attr_textColorPrimaryNoDisable : Int32 = 16842811

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorSecondary>
pub const R_attr_textColorSecondary : Int32 = 16842808

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorSecondaryInverse>
pub const R_attr_textColorSecondaryInverse : Int32 = 16842810

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorSecondaryInverseNoDisable>
pub const R_attr_textColorSecondaryInverseNoDisable : Int32 = 16842814

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorSecondaryNoDisable>
pub const R_attr_textColorSecondaryNoDisable : Int32 = 16842812

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorTertiary>
pub const R_attr_textColorTertiary : Int32 = 16843282

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textColorTertiaryInverse>
pub const R_attr_textColorTertiaryInverse : Int32 = 16843283

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textCursorDrawable>
pub const R_attr_textCursorDrawable : Int32 = 16843618

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textDirection>
pub const R_attr_textDirection : Int32 = 16843696

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textEditNoPasteWindowLayout>
pub const R_attr_textEditNoPasteWindowLayout : Int32 = 16843541

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textEditPasteWindowLayout>
pub const R_attr_textEditPasteWindowLayout : Int32 = 16843540

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textEditSideNoPasteWindowLayout>
pub const R_attr_textEditSideNoPasteWindowLayout : Int32 = 16843615

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textEditSidePasteWindowLayout>
pub const R_attr_textEditSidePasteWindowLayout : Int32 = 16843614

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textEditSuggestionItemLayout>
pub const R_attr_textEditSuggestionItemLayout : Int32 = 16843636

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textFilterEnabled>
pub const R_attr_textFilterEnabled : Int32 = 16843007

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textFontWeight>
pub const R_attr_textFontWeight : Int32 = 16844165

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textIsSelectable>
pub const R_attr_textIsSelectable : Int32 = 16843542

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textLocale>
pub const R_attr_textLocale : Int32 = 16844178

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textOff>
pub const R_attr_textOff : Int32 = 16843045

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textOn>
pub const R_attr_textOn : Int32 = 16843044

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textScaleX>
pub const R_attr_textScaleX : Int32 = 16843089

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textSelectHandle>
pub const R_attr_textSelectHandle : Int32 = 16843463

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textSelectHandleLeft>
pub const R_attr_textSelectHandleLeft : Int32 = 16843461

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textSelectHandleRight>
pub const R_attr_textSelectHandleRight : Int32 = 16843462

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textSelectHandleWindowStyle>
pub const R_attr_textSelectHandleWindowStyle : Int32 = 16843464

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textSize>
pub const R_attr_textSize : Int32 = 16842901

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textStyle>
pub const R_attr_textStyle : Int32 = 16842903

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textSuggestionsWindowStyle>
pub const R_attr_textSuggestionsWindowStyle : Int32 = 16843635

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#textViewStyle>
pub const R_attr_textViewStyle : Int32 = 16842884

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#theme>
pub const R_attr_theme : Int32 = 16842752

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#thickness>
pub const R_attr_thickness : Int32 = 16843360

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#thicknessRatio>
pub const R_attr_thicknessRatio : Int32 = 16843164

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#thumb>
pub const R_attr_thumb : Int32 = 16843074

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#thumbOffset>
pub const R_attr_thumbOffset : Int32 = 16843075

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#thumbPosition>
pub const R_attr_thumbPosition : Int32 = 16844005

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#thumbTextPadding>
pub const R_attr_thumbTextPadding : Int32 = 16843634

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#thumbTint>
pub const R_attr_thumbTint : Int32 = 16843889

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#thumbTintMode>
pub const R_attr_thumbTintMode : Int32 = 16843890

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#thumbnail>
pub const R_attr_thumbnail : Int32 = 16843429

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tickMark>
pub const R_attr_tickMark : Int32 = 16844042

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tickMarkTint>
pub const R_attr_tickMarkTint : Int32 = 16844043

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tickMarkTintMode>
pub const R_attr_tickMarkTintMode : Int32 = 16844044

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tileMode>
pub const R_attr_tileMode : Int32 = 16843265

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tileModeX>
pub const R_attr_tileModeX : Int32 = 16843895

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tileModeY>
pub const R_attr_tileModeY : Int32 = 16843896

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tileService>
pub const R_attr_tileService : Int32 = 16844391

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#timePickerDialogTheme>
pub const R_attr_timePickerDialogTheme : Int32 = 16843934

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#timePickerMode>
pub const R_attr_timePickerMode : Int32 = 16843956

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#timePickerStyle>
pub const R_attr_timePickerStyle : Int32 = 16843933

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#timeZone>
pub const R_attr_timeZone : Int32 = 16843724

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tint>
pub const R_attr_tint : Int32 = 16843041

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tintMode>
pub const R_attr_tintMode : Int32 = 16843771

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#title>
pub const R_attr_title : Int32 = 16843233

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#titleCondensed>
pub const R_attr_titleCondensed : Int32 = 16843234

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#titleMargin>
pub const R_attr_titleMargin : Int32 = 16844024

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#titleMarginBottom>
pub const R_attr_titleMarginBottom : Int32 = 16844028

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#titleMarginEnd>
pub const R_attr_titleMarginEnd : Int32 = 16844026

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#titleMarginStart>
pub const R_attr_titleMarginStart : Int32 = 16844025

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#titleMarginTop>
pub const R_attr_titleMarginTop : Int32 = 16844027

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#titleTextAppearance>
pub const R_attr_titleTextAppearance : Int32 = 16843822

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#titleTextColor>
pub const R_attr_titleTextColor : Int32 = 16844003

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#titleTextStyle>
pub const R_attr_titleTextStyle : Int32 = 16843512

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#toAlpha>
pub const R_attr_toAlpha : Int32 = 16843211

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#toDegrees>
pub const R_attr_toDegrees : Int32 = 16843188

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#toExtendBottom>
pub const R_attr_toExtendBottom : Int32 = 16844390

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#toExtendLeft>
pub const R_attr_toExtendLeft : Int32 = 16844387

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#toExtendRight>
pub const R_attr_toExtendRight : Int32 = 16844389

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#toExtendTop>
pub const R_attr_toExtendTop : Int32 = 16844388

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#toId>
pub const R_attr_toId : Int32 = 16843849

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#toScene>
pub const R_attr_toScene : Int32 = 16843742

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#toXDelta>
pub const R_attr_toXDelta : Int32 = 16843207

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#toXScale>
pub const R_attr_toXScale : Int32 = 16843203

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#toYDelta>
pub const R_attr_toYDelta : Int32 = 16843209

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#toYScale>
pub const R_attr_toYScale : Int32 = 16843205

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#toolbarStyle>
pub const R_attr_toolbarStyle : Int32 = 16843946

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tooltipText>
pub const R_attr_tooltipText : Int32 = 16844084

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#top>
pub const R_attr_top : Int32 = 16843182

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#topBright>
pub const R_attr_topBright : Int32 = 16842955

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#topDark>
pub const R_attr_topDark : Int32 = 16842951

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#topLeftRadius>
pub const R_attr_topLeftRadius : Int32 = 16843177

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#topOffset>
pub const R_attr_topOffset : Int32 = 16843352

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#topRightRadius>
pub const R_attr_topRightRadius : Int32 = 16843178

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#touchscreenBlocksFocus>
pub const R_attr_touchscreenBlocksFocus : Int32 = 16843919

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#track>
pub const R_attr_track : Int32 = 16843631

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#trackTint>
pub const R_attr_trackTint : Int32 = 16843993

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#trackTintMode>
pub const R_attr_trackTintMode : Int32 = 16843994

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#transcriptMode>
pub const R_attr_transcriptMode : Int32 = 16843008

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#transformPivotX>
pub const R_attr_transformPivotX : Int32 = 16843552

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#transformPivotY>
pub const R_attr_transformPivotY : Int32 = 16843553

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#transition>
pub const R_attr_transition : Int32 = 16843743

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#transitionGroup>
pub const R_attr_transitionGroup : Int32 = 16843777

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#transitionName>
pub const R_attr_transitionName : Int32 = 16843776

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#transitionOrdering>
pub const R_attr_transitionOrdering : Int32 = 16843744

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#transitionVisibilityMode>
pub const R_attr_transitionVisibilityMode : Int32 = 16843900

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#translateX>
pub const R_attr_translateX : Int32 = 16843866

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#translateY>
pub const R_attr_translateY : Int32 = 16843867

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#translationX>
pub const R_attr_translationX : Int32 = 16843554

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#translationY>
pub const R_attr_translationY : Int32 = 16843555

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#translationZ>
pub const R_attr_translationZ : Int32 = 16843770

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#trimPathEnd>
pub const R_attr_trimPathEnd : Int32 = 16843785

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#trimPathOffset>
pub const R_attr_trimPathOffset : Int32 = 16843786

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#trimPathStart>
pub const R_attr_trimPathStart : Int32 = 16843784

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#ttcIndex>
pub const R_attr_ttcIndex : Int32 = 16844143

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#tunerCount>
pub const R_attr_tunerCount : Int32 = 16844061

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#turnScreenOn>
pub const R_attr_turnScreenOn : Int32 = 16844138

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#type>
pub const R_attr_type : Int32 = 16843169

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#typeface>
pub const R_attr_typeface : Int32 = 16842902

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#uiOptions>
pub const R_attr_uiOptions : Int32 = 16843672

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#uncertainGestureColor>
pub const R_attr_uncertainGestureColor : Int32 = 16843382

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#unfocusedMonthDateColor>
pub const R_attr_unfocusedMonthDateColor : Int32 = 16843588

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#unselectedAlpha>
pub const R_attr_unselectedAlpha : Int32 = 16843278

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#updatePeriodMillis>
pub const R_attr_updatePeriodMillis : Int32 = 16843344

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#use32bitAbi>
pub const R_attr_use32bitAbi : Int32 = 16844053

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#useAppZygote>
pub const R_attr_useAppZygote : Int32 = 16844183

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#useBoundsForWidth>
pub const R_attr_useBoundsForWidth : Int32 = 16844440

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#useDefaultMargins>
pub const R_attr_useDefaultMargins : Int32 = 16843641

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#useEmbeddedDex>
pub const R_attr_useEmbeddedDex : Int32 = 16844190

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#useIntrinsicSizeAsMinimum>
pub const R_attr_useIntrinsicSizeAsMinimum : Int32 = 16843536

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#useLevel>
pub const R_attr_useLevel : Int32 = 16843167

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#useLocalePreferredLineHeightForMinimum>
pub const R_attr_useLocalePreferredLineHeightForMinimum : Int32 = 16844445

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#userVisible>
pub const R_attr_userVisible : Int32 = 16843409

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#usesCleartextTraffic>
pub const R_attr_usesCleartextTraffic : Int32 = 16844012

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#usesPermissionFlags>
pub const R_attr_usesPermissionFlags : Int32 = 16844356

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#value>
pub const R_attr_value : Int32 = 16842788

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#valueFrom>
pub const R_attr_valueFrom : Int32 = 16843486

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#valueTo>
pub const R_attr_valueTo : Int32 = 16843487

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#valueType>
pub const R_attr_valueType : Int32 = 16843488

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#variablePadding>
pub const R_attr_variablePadding : Int32 = 16843157

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#vendor>
pub const R_attr_vendor : Int32 = 16843751

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#version>
pub const R_attr_version : Int32 = 16844057

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#versionCode>
pub const R_attr_versionCode : Int32 = 16843291

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#versionCodeMajor>
pub const R_attr_versionCodeMajor : Int32 = 16844150

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#versionMajor>
pub const R_attr_versionMajor : Int32 = 16844151

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#versionName>
pub const R_attr_versionName : Int32 = 16843292

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#verticalCorrection>
pub const R_attr_verticalCorrection : Int32 = 16843322

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#verticalDivider>
pub const R_attr_verticalDivider : Int32 = 16843054

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#verticalGap>
pub const R_attr_verticalGap : Int32 = 16843328

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#verticalScrollbarPosition>
pub const R_attr_verticalScrollbarPosition : Int32 = 16843572

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#verticalSpacing>
pub const R_attr_verticalSpacing : Int32 = 16843029

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#viewportHeight>
pub const R_attr_viewportHeight : Int32 = 16843779

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#viewportWidth>
pub const R_attr_viewportWidth : Int32 = 16843778

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#visibility>
pub const R_attr_visibility : Int32 = 16842972

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#visible>
pub const R_attr_visible : Int32 = 16843156

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#visibleToInstantApps>
pub const R_attr_visibleToInstantApps : Int32 = 16844081

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#vmSafeMode>
pub const R_attr_vmSafeMode : Int32 = 16843448

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#voiceIcon>
pub const R_attr_voiceIcon : Int32 = 16843908

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#voiceLanguage>
pub const R_attr_voiceLanguage : Int32 = 16843349

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#voiceLanguageModel>
pub const R_attr_voiceLanguageModel : Int32 = 16843347

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#voiceMaxResults>
pub const R_attr_voiceMaxResults : Int32 = 16843350

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#voicePromptText>
pub const R_attr_voicePromptText : Int32 = 16843348

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#voiceSearchMode>
pub const R_attr_voiceSearchMode : Int32 = 16843346

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperCloseEnterAnimation>
pub const R_attr_wallpaperCloseEnterAnimation : Int32 = 16843413

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperCloseExitAnimation>
pub const R_attr_wallpaperCloseExitAnimation : Int32 = 16843414

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperIntraCloseEnterAnimation>
pub const R_attr_wallpaperIntraCloseEnterAnimation : Int32 = 16843417

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperIntraCloseExitAnimation>
pub const R_attr_wallpaperIntraCloseExitAnimation : Int32 = 16843418

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperIntraOpenEnterAnimation>
pub const R_attr_wallpaperIntraOpenEnterAnimation : Int32 = 16843415

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperIntraOpenExitAnimation>
pub const R_attr_wallpaperIntraOpenExitAnimation : Int32 = 16843416

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperOpenEnterAnimation>
pub const R_attr_wallpaperOpenEnterAnimation : Int32 = 16843411

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#wallpaperOpenExitAnimation>
pub const R_attr_wallpaperOpenExitAnimation : Int32 = 16843412

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#webTextViewStyle>
pub const R_attr_webTextViewStyle : Int32 = 16843449

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#webViewStyle>
pub const R_attr_webViewStyle : Int32 = 16842885

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#weekDayTextAppearance>
pub const R_attr_weekDayTextAppearance : Int32 = 16843592

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#weekNumberColor>
pub const R_attr_weekNumberColor : Int32 = 16843589

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#weekSeparatorLineColor>
pub const R_attr_weekSeparatorLineColor : Int32 = 16843590

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#weightSum>
pub const R_attr_weightSum : Int32 = 16843048

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#widgetCategory>
pub const R_attr_widgetCategory : Int32 = 16843716

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#widgetFeatures>
pub const R_attr_widgetFeatures : Int32 = 16844153

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#widgetLayout>
pub const R_attr_widgetLayout : Int32 = 16843243

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#width>
pub const R_attr_width : Int32 = 16843097

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowActionBar>
pub const R_attr_windowActionBar : Int32 = 16843469

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowActionBarOverlay>
pub const R_attr_windowActionBarOverlay : Int32 = 16843492

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowActionModeOverlay>
pub const R_attr_windowActionModeOverlay : Int32 = 16843485

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowActivityTransitions>
pub const R_attr_windowActivityTransitions : Int32 = 16843981

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowAllowEnterTransitionOverlap>
pub const R_attr_windowAllowEnterTransitionOverlap : Int32 = 16843836

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowAllowReturnTransitionOverlap>
pub const R_attr_windowAllowReturnTransitionOverlap : Int32 = 16843835

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowAnimationStyle>
pub const R_attr_windowAnimationStyle : Int32 = 16842926

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowBackground>
pub const R_attr_windowBackground : Int32 = 16842836

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowBackgroundBlurRadius>
pub const R_attr_windowBackgroundBlurRadius : Int32 = 16844331

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowBackgroundFallback>
pub const R_attr_windowBackgroundFallback : Int32 = 16844035

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowBlurBehindEnabled>
pub const R_attr_windowBlurBehindEnabled : Int32 = 16844316

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowBlurBehindRadius>
pub const R_attr_windowBlurBehindRadius : Int32 = 16844315

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowClipToOutline>
pub const R_attr_windowClipToOutline : Int32 = 16843947

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowCloseOnTouchOutside>
pub const R_attr_windowCloseOnTouchOutside : Int32 = 16843611

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowContentOverlay>
pub const R_attr_windowContentOverlay : Int32 = 16842841

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowContentTransitionManager>
pub const R_attr_windowContentTransitionManager : Int32 = 16843769

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowContentTransitions>
pub const R_attr_windowContentTransitions : Int32 = 16843768

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowDisablePreview>
pub const R_attr_windowDisablePreview : Int32 = 16843298

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowDrawsSystemBarBackgrounds>
pub const R_attr_windowDrawsSystemBarBackgrounds : Int32 = 16843856

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowElevation>
pub const R_attr_windowElevation : Int32 = 16843920

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowEnableSplitTouch>
pub const R_attr_windowEnableSplitTouch : Int32 = 16843543

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowEnterAnimation>
pub const R_attr_windowEnterAnimation : Int32 = 16842932

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowEnterTransition>
pub const R_attr_windowEnterTransition : Int32 = 16843831

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowExitAnimation>
pub const R_attr_windowExitAnimation : Int32 = 16842933

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowExitTransition>
pub const R_attr_windowExitTransition : Int32 = 16843832

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowFrame>
pub const R_attr_windowFrame : Int32 = 16842837

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowFullscreen>
pub const R_attr_windowFullscreen : Int32 = 16843277

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowHideAnimation>
pub const R_attr_windowHideAnimation : Int32 = 16842935

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowIsFloating>
pub const R_attr_windowIsFloating : Int32 = 16842839

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowIsFrameRatePowerSavingsBalanced>
pub const R_attr_windowIsFrameRatePowerSavingsBalanced : Int32 = 16844451

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowIsTranslucent>
pub const R_attr_windowIsTranslucent : Int32 = 16842840

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowLayoutAffinity>
pub const R_attr_windowLayoutAffinity : Int32 = 16844313

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowLayoutInDisplayCutoutMode>
pub const R_attr_windowLayoutInDisplayCutoutMode : Int32 = 16844166

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowLightNavigationBar>
pub const R_attr_windowLightNavigationBar : Int32 = 16844140

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowLightStatusBar>
pub const R_attr_windowLightStatusBar : Int32 = 16844000

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowMinWidthMajor>
pub const R_attr_windowMinWidthMajor : Int32 = 16843606

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowMinWidthMinor>
pub const R_attr_windowMinWidthMinor : Int32 = 16843607

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowNoDisplay>
pub const R_attr_windowNoDisplay : Int32 = 16843294

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowNoMoveAnimation>
pub const R_attr_windowNoMoveAnimation : Int32 = 16844421

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowNoTitle>
pub const R_attr_windowNoTitle : Int32 = 16842838

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowOptOutEdgeToEdgeEnforcement>
pub const R_attr_windowOptOutEdgeToEdgeEnforcement : Int32 = 16844442

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowOverscan>
pub const R_attr_windowOverscan : Int32 = 16843727

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowReenterTransition>
pub const R_attr_windowReenterTransition : Int32 = 16843951

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowReturnTransition>
pub const R_attr_windowReturnTransition : Int32 = 16843950

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSharedElementEnterTransition>
pub const R_attr_windowSharedElementEnterTransition : Int32 = 16843833

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSharedElementExitTransition>
pub const R_attr_windowSharedElementExitTransition : Int32 = 16843834

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSharedElementReenterTransition>
pub const R_attr_windowSharedElementReenterTransition : Int32 = 16843953

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSharedElementReturnTransition>
pub const R_attr_windowSharedElementReturnTransition : Int32 = 16843952

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSharedElementsUseOverlay>
pub const R_attr_windowSharedElementsUseOverlay : Int32 = 16843963

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowShowAnimation>
pub const R_attr_windowShowAnimation : Int32 = 16842934

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowShowWallpaper>
pub const R_attr_windowShowWallpaper : Int32 = 16843410

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSoftInputMode>
pub const R_attr_windowSoftInputMode : Int32 = 16843307

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashScreenAnimatedIcon>
pub const R_attr_windowSplashScreenAnimatedIcon : Int32 = 16844333

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashScreenAnimationDuration>
pub const R_attr_windowSplashScreenAnimationDuration : Int32 = 16844334

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashScreenBackground>
pub const R_attr_windowSplashScreenBackground : Int32 = 16844332

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashScreenBehavior>
pub const R_attr_windowSplashScreenBehavior : Int32 = 16844392

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashScreenBrandingImage>
pub const R_attr_windowSplashScreenBrandingImage : Int32 = 16844335

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashScreenIconBackgroundColor>
pub const R_attr_windowSplashScreenIconBackgroundColor : Int32 = 16844336

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSplashscreenContent>
pub const R_attr_windowSplashscreenContent : Int32 = 16844132

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowSwipeToDismiss>
pub const R_attr_windowSwipeToDismiss : Int32 = 16843763

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowTitleBackgroundStyle>
pub const R_attr_windowTitleBackgroundStyle : Int32 = 16842844

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowTitleSize>
pub const R_attr_windowTitleSize : Int32 = 16842842

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowTitleStyle>
pub const R_attr_windowTitleStyle : Int32 = 16842843

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowTransitionBackgroundFadeDuration>
pub const R_attr_windowTransitionBackgroundFadeDuration : Int32 = 16843873

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowTranslucentNavigation>
pub const R_attr_windowTranslucentNavigation : Int32 = 16843760

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#windowTranslucentStatus>
pub const R_attr_windowTranslucentStatus : Int32 = 16843759

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#writePermission>
pub const R_attr_writePermission : Int32 = 16842760

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#x>
pub const R_attr_x : Int32 = 16842924

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#xlargeScreens>
pub const R_attr_xlargeScreens : Int32 = 16843455

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#y>
pub const R_attr_y : Int32 = 16842925

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#yearListItemTextAppearance>
pub const R_attr_yearListItemTextAppearance : Int32 = 16843929

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#yearListSelectorColor>
pub const R_attr_yearListSelectorColor : Int32 = 16843930

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#yesNoPreferenceStyle>
pub const R_attr_yesNoPreferenceStyle : Int32 = 16842896

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#zAdjustment>
pub const R_attr_zAdjustment : Int32 = 16843201

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#zygotePreloadName>
pub const R_attr_zygotePreloadName : Int32 = 16844189

///|
let m_r_attr__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$attr", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.attr#attr()>
pub fn R_attr::new() -> R_attr {
  let made = m_r_attr__new.invoke_new_0()
  match made {
    Some(obj) => R_attr::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_attr::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_attr::cast(obj : T) -> R_attr? {
  @JniRuntime.cast(obj.as_jobject())
}
