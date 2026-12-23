#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.canvas.transition.progress

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/graphics/displayable/event/DisplayChangeEventListener.rkt"
  "../../../../../../java/lang/Integer.rkt"
  "./ProgressCanvas.rkt")
(lazy-require ["../../../../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE)])
(lazy-require ["../../../../../../org/allbinary/AndroidUtil.rkt" (AndroidUtil.jstatic_NULL_ACTIVITY)])
(lazy-require ["../../../../../../org/allbinary/image/GameFeatureImageCacheFactory.rkt" (GameFeatureImageCacheFactory.jm_init_0 GameFeatureImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/image/PreResourceImageUtil.rkt" (PreResourceImageUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../../org/allbinary/logic/java/exception/ExceptionUtil.rkt" (ExceptionUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/configuration/feature/MainFeatureFactory.rkt" (MainFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.rkt" (DisplayChangeEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/media/image/ImageScaleUtil.rkt" (ImageScaleUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/animation/image/ImageAnimation.rkt" (ImageAnimation.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/thread/NullRunnable.rkt" (NullRunnable.jm_getInstance_0)])
(lazy-require ["./ShowTitleProgressBarRunnable.rkt" (ShowTitleProgressBarRunnable.jnew_2)])
(lazy-require ["./DismissTitleProgressBarRunnable.rkt" (DismissTitleProgressBarRunnable.jnew_2)])
(lazy-require ["./TitleProgressBarSetProgressRunnable.rkt" (TitleProgressBarSetProgressRunnable.jnew_2)])
(lazy-require ["./TitleProgressBarPortionSetProgressRunnable.rkt" (TitleProgressBarPortionSetProgressRunnable.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./ProgressCanvas.rkt"))
(provide (all-from-out "../../../../../../org/allbinary/graphics/displayable/event/DisplayChangeEventListener.rkt"))

(define AndroidBasicTitleProgressBar%
  (class ProgressCanvas%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar")
    (field [f_showTitleProgressBarRunnable JR.null])
    (field [f_dismissTitleProgressBarRunnable JR.null])
    (field [f_titleProgressDialogPortionSetProgressRunnable JR.null])
    (field [f_titleProgressDialogSetProgressRunnable JR.null])
    (field [f_midletActivity JR.null])
    (field [f_portion 0])
    (field [f_IMAGE JR.null])
    (field [f_image JR.null])
    (field [f_animation JR.null])
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)) _e)))])
            (when (not (= (AndroidBasicTitleProgressBar.jstatic_background) 0))
                (begin
                (JR.send (ResourceUtil.jm_getInstance_0) jm_addResource_2 (AndroidBasicTitleProgressBar.jstatic_RESOURCE) (AndroidBasicTitleProgressBar.jstatic_background))
                (GameFeatureImageCacheFactory.jm_init_0)
                (JR.set-field! f_image this (JR.send (ImageCacheFactory.jm_getInstance_0) jm_getWithKey_1 (AndroidBasicTitleProgressBar.jstatic_RESOURCE)))))))))
    (define/public (jm_initActivity_1 _activity)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)) _e)))])
            (when (not (eq? (JR.get-field f_midletActivity this) _activity))
                (begin
                (JR.set-field! f_midletActivity this _activity)
                (JR.set-field! f_showTitleProgressBarRunnable this (ShowTitleProgressBarRunnable.jnew_2 (JR.get-field f_midletActivity this) this))
                (JR.set-field! f_dismissTitleProgressBarRunnable this (DismissTitleProgressBarRunnable.jnew_2 (JR.get-field f_midletActivity this) this))
                (JR.set-field! f_titleProgressDialogSetProgressRunnable this (TitleProgressBarSetProgressRunnable.jnew_2 (JR.get-field f_midletActivity this) this))
                (JR.set-field! f_titleProgressDialogPortionSetProgressRunnable this (TitleProgressBarPortionSetProgressRunnable.jnew_2 (JR.get-field f_midletActivity this) this))
                (JR.send this jm_loadProgressImages_0)))
            (JR.send this jm_updateCurrent_0)))))
    (define/public (jm_updateCurrent_0)
    (let ([_displayInfo JR.null][_currentImage JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_UPDATE (JR.get-field f_commonStrings this)) _e)))])
            (if (not (JR.send this jm_isBackground_0))
                (begin
                (JR.set-field! f_animation this (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0)))
                (when (not (= (AndroidBasicTitleProgressBar.jstatic_background) 0))
                (begin
                (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
                (set! _currentImage JR.null)
                (if (JR.send _displayInfo jm_isPortrait_0)
                    (begin
                    (set! _currentImage (JR.send this jm_getImage_1 0)))
                    (begin
                    (set! _currentImage (JR.send this jm_getImage_1 2))))
                (if (JR.null? _currentImage)
                    (begin
                    (JR.set-field! f_animation this (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0)))
                    (begin
                    (JR.set-field! f_animation this (ImageAnimation.jnew_2 _currentImage (AnimationBehavior.jm_getInstance_0))))))))))))
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_onDisplayChangeEvent_1 _displayChangeEvent)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) (JR.send (ExceptionUtil.jm_getInstance_0) jm_getStackTrace_1 _e)) this (JR.get-field f_ON_DISPLAY_CHANGE_EVENT (JR.get-field f_canvasStrings this)))
            (JR.set-field! f_animation this (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))))])
            (JR.send this jm_loadProgressImages_0)
            (JR.send this jm_updateCurrent_0)))))
    (define/public (jm_loadProgressImages_0)
    (let ([_displayInfo JR.null][_lastWidth JR.null][_lastHeight JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "IllegalArgumentException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "IllegalArgumentException " (JR.send (ExceptionUtil.jm_getInstance_0) jm_getStackTrace_1 _e)) this "loadProgressImages")
            (JR.set-field! f_animation this (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) (JR.send (ExceptionUtil.jm_getInstance_0) jm_getStackTrace_1 _e)) this "loadProgressImages")
            (JR.set-field! f_animation this (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))))])
            (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
            (set! _lastWidth (JR.send _displayInfo jm_getLastWidth_0))
            (set! _lastHeight (JR.send _displayInfo jm_getLastHeight_0))
            (if (JR.send _displayInfo jm_isPortraitWH_2 _lastWidth _lastHeight)
                (begin
                (JR.send this jm_setImages_3 0 _lastWidth _lastHeight))
                (begin
                (JR.send this jm_setImages_3 2 _lastWidth _lastHeight)))))))
    (define/public (jm_isInitialized_0)
    (let ()
      (let/ec jreturn
        (if (not (eq? (JR.get-field f_midletActivity this) (AndroidUtil.jstatic_NULL_ACTIVITY)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/override (jm_start_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_START_METHOD_NAME (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_START_METHOD_NAME (JR.get-field f_commonStrings this)))
            (super jm_start_0)
            (JR.send (JR.get-field f_midletActivity this) jm_runOnUiThread_1 (JR.get-field f_showTitleProgressBarRunnable this))))))
    (define/override (jm_end_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_END_METHOD_NAME (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_END_METHOD_NAME (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_midletActivity this) jm_runOnUiThread_1 (JR.get-field f_dismissTitleProgressBarRunnable this))
            (super jm_end_0)))))
    (define/override (jm_addEarlyPortion_3 _value _text _index)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ADD_PORTION this) _e)))])
            (JR.set-field! f_portion this _value)
            (super jm_addEarlyPortion_3 _value _text _index)
            (when (not (eq? (JR.get-field f_midletActivity this) (AndroidUtil.jstatic_NULL_ACTIVITY)))
                (begin
                (JR.send (JR.get-field f_midletActivity this) jm_runOnUiThread_1 (JR.get-field f_titleProgressDialogPortionSetProgressRunnable this))))))))
    (define/override (jm_addPortion_3 _value _text _index)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ADD_PORTION this) _e)))])
            (JR.set-field! f_portion this _value)
            (super jm_addPortion_3 _value _text _index)
            (JR.send (JR.get-field f_midletActivity this) jm_runOnUiThread_1 (JR.get-field f_titleProgressDialogPortionSetProgressRunnable this))))))
    (define/override (jm_addNormalPortion_2 _value _text)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ADD_PORTION this) _e)))])
            (JR.set-field! f_portion this _value)
            (super jm_addNormalPortion_2 _value _text)
            (JR.send (JR.get-field f_midletActivity this) jm_runOnUiThread_1 (JR.get-field f_titleProgressDialogPortionSetProgressRunnable this))))))
    (define/override (jm_setValue_1 _value)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setValue" _e)))])
            (super jm_setValue_1 _value)
            (JR.send (JR.get-field f_midletActivity this) jm_runOnUiThread_1 (JR.get-field f_titleProgressDialogSetProgressRunnable this))))))
    (define/public (jm_waitUntilDisplayed_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setImages_3 _index _lastWidth _lastHeight)
    (let ([_image JR.null][_nextIndex JR.null])
      (let/ec jreturn
        (set! _image (JR.get-field f_image this))
        (when (not (eq? _image (NullImage.jstatic_NULL_IMAGE)))
            (begin
            (if (JR.send (Features.jm_getInstance_0) jm_isFeature_1 (JR.get-field f_FULL_SCREEN (MainFeatureFactory.jm_getInstance_0)))
                (begin
                (when (eq? (vector-ref (JR.get-field f_IMAGE this) _index) (NullImage.jstatic_NULL_IMAGE))
                    (begin
                    (vector-set! (JR.get-field f_IMAGE this) _index (JR.send (ImageScaleUtil.jm_getInstance_0) jm_createImage2_7 (ImageCacheFactory.jm_getInstance_0) _image (JR.f32 _lastWidth) (JR.f32 (JR.send _image jm_getWidth_0)) (JR.f32 (- (JR.f32 _lastHeight) 20.0)) (JR.f32 (JR.send _image jm_getHeight_0)) #f)))))
                (begin
                (set! _nextIndex (JR.i32 (+ _index 1)))
                (when (eq? (vector-ref (JR.get-field f_IMAGE this) _nextIndex) (NullImage.jstatic_NULL_IMAGE))
                    (begin
                    (vector-set! (JR.get-field f_IMAGE this) _nextIndex (JR.send (ImageScaleUtil.jm_getInstance_0) jm_createImage2_7 (ImageCacheFactory.jm_getInstance_0) _image (JR.f32 _lastWidth) (JR.f32 (JR.send _image jm_getWidth_0)) (JR.f32 (- (JR.f32 _lastHeight) 28.0)) (JR.f32 (JR.send _image jm_getHeight_0)) #f)))))))))))
    (define/public (jm_initOpenGL_1 _graphics)
    (let ([_preResourceImageUtil JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))
        (JR.set-field! f_image this (JR.send (GameFeatureImageCacheFactory.jm_getInstance_0) jm_getWithKey_1 (AndroidBasicTitleProgressBar.jstatic_RESOURCE)))
        (set! _preResourceImageUtil (PreResourceImageUtil.jm_getInstance_0))
        (set! _size (JR.length (JR.get-field f_IMAGE this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (when (not (eq? (vector-ref (JR.get-field f_IMAGE this) _index) (NullImage.jstatic_NULL_IMAGE)))
                (begin
                (vector-set! (JR.get-field f_IMAGE this) _index (JR.send _preResourceImageUtil jm_encapsulate_1 (vector-ref (JR.get-field f_IMAGE this) _index))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_updateCurrent_0))))
    (define/override (jm_update_1 _graphics)
    (let ([_preResourceImageUtil JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_UPDATE (JR.get-field f_commonStrings this)))
        (JR.send this jm_initOpenGL_1 _graphics)
        (JR.set-field! f_image this (JR.send (GameFeatureImageCacheFactory.jm_getInstance_0) jm_getWithKey_1 (AndroidBasicTitleProgressBar.jstatic_RESOURCE)))
        (set! _preResourceImageUtil (PreResourceImageUtil.jm_getInstance_0))
        (set! _size (JR.length (JR.get-field f_IMAGE this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (when (not (eq? (vector-ref (JR.get-field f_IMAGE this) _index) (NullImage.jstatic_NULL_IMAGE)))
                (begin
                (JR.send _preResourceImageUtil jm_update_2 _graphics (vector-ref (JR.get-field f_IMAGE this) _index)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getImage_1 _index)
    (let ([_image JR.null])
      (let/ec jreturn
        (set! _image (NullImage.jstatic_NULL_IMAGE))
        (if (JR.send (Features.jm_getInstance_0) jm_isFeature_1 (JR.get-field f_FULL_SCREEN (MainFeatureFactory.jm_getInstance_0)))
            (begin
            (set! _image (vector-ref (JR.get-field f_IMAGE this) _index)))
            (begin
            (set! _image (vector-ref (JR.get-field f_IMAGE this) (JR.i32 (+ _index 1))))))
        (jreturn _image))))
    (define/override (jm_paint2_1 _graphics)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PAINT (JR.get-field f_canvasStrings this)) _e)))])
            (JR.send (JR.get-field f_animation this) jm_paintXY_3 _graphics 0 20)
            (super jm_paint2_1 _graphics)))))
    (define/override (jm_setBackground_1 _background)
    (let ()
      (let/ec jreturn
        (super jm_setBackground_1 _background)
        (JR.send this jm_updateCurrent_0))))
    (define/public (jm_setPortion_1 _portion)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_portion this _portion))))
    (define/public (jm_getPortion_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_portion this)))))))
(define (AndroidBasicTitleProgressBar.jclassValue) AndroidBasicTitleProgressBar%)
(JR.registerType "AndroidBasicTitleProgressBar" AndroidBasicTitleProgressBar%)

(JR.registerClass! AndroidBasicTitleProgressBar% ProgressCanvas% #f)

(define AndroidBasicTitleProgressBar.jcell_RESOURCE 'jnone)
(define (AndroidBasicTitleProgressBar.jstatic_RESOURCE)
  (when (eq? AndroidBasicTitleProgressBar.jcell_RESOURCE 'jnone) (set! AndroidBasicTitleProgressBar.jcell_RESOURCE "ProgressImage"))
  AndroidBasicTitleProgressBar.jcell_RESOURCE)
(define (AndroidBasicTitleProgressBar.jsetstatic_RESOURCE value)
  (JR.clinitChain ProgressCanvas%) (set! AndroidBasicTitleProgressBar.jcell_RESOURCE value))

(define AndroidBasicTitleProgressBar.jcell_background 'jnone)
(define (AndroidBasicTitleProgressBar.jstatic_background)
  (JR.clinitChain ProgressCanvas%)
  (when (eq? AndroidBasicTitleProgressBar.jcell_background 'jnone) (set! AndroidBasicTitleProgressBar.jcell_background 0))
  AndroidBasicTitleProgressBar.jcell_background)
(define (AndroidBasicTitleProgressBar.jsetstatic_background value)
  (JR.clinitChain ProgressCanvas%) (set! AndroidBasicTitleProgressBar.jcell_background value))

(define (AndroidBasicTitleProgressBar.jinit_3 this _title _backgroundBasicColor _foregroundBasicColor)
  (ProgressCanvas.jinit_3 this _title _backgroundBasicColor _foregroundBasicColor)
    (set-field! f_showTitleProgressBarRunnable this (NullRunnable.jm_getInstance_0))
    (set-field! f_dismissTitleProgressBarRunnable this (NullRunnable.jm_getInstance_0))
    (set-field! f_titleProgressDialogPortionSetProgressRunnable this (NullRunnable.jm_getInstance_0))
    (set-field! f_titleProgressDialogSetProgressRunnable this (NullRunnable.jm_getInstance_0))
    (set-field! f_midletActivity this (AndroidUtil.jstatic_NULL_ACTIVITY))
    (set-field! f_portion this 0)
    (set-field! f_IMAGE this (JR.newArray JR.null 4))
    (set-field! f_image this (NullImage.jstatic_NULL_IMAGE))
    (set-field! f_animation this (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (JR.send this jm_init_0)
        (JR.send (DisplayChangeEventHandler.jm_getInstance_0) jm_addListenerInterface_1 this)
        (set! _size (JR.length (JR.get-field f_IMAGE this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_IMAGE this) _index (NullImage.jstatic_NULL_IMAGE)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (AndroidBasicTitleProgressBar.jnew_3 _title _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain ProgressCanvas%)
  (define this (new AndroidBasicTitleProgressBar% [jclass "AndroidBasicTitleProgressBar"]))
  (AndroidBasicTitleProgressBar.jinit_3 this _title _backgroundBasicColor _foregroundBasicColor)
  this)

(define (AndroidBasicTitleProgressBar.jm_setBackgroundResource_1 _background)
  (JR.clinitChain ProgressCanvas%)
    (let ()
      (let/ec jreturn
        (set! AndroidBasicTitleProgressBar.jcell_background _background))))



