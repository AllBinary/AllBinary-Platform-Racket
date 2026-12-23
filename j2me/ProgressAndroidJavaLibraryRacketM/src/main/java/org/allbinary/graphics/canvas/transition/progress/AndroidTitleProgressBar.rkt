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
  "../../../../../../java/lang/Runnable.rkt"
  "./ProgressCanvas.rkt")
(lazy-require ["../../../../../../org/allbinary/android/activity/NullProgressActivity.rkt" (NullProgressActivity.jstatic_NULL_PROGRESS_ACTIVITY)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ProgressCanvas.rkt"))

(define AndroidTitleProgressBar%
  (class ProgressCanvas%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar")
    (field [f_showTitleProgressBarRunnable JR.null])
    (field [f_dismissTitleProgressBarRunnable JR.null])
    (field [f_progressDialogPortionSetProgressRunnable JR.null])
    (field [f_progressDialogSetProgressRunnable JR.null])
    (field [f_progressActivity JR.null])
    (field [f_portion 0])
    (define/override (jm_init_1 _activity)
      (if (and (JR.namedInstance? _activity "ProgressActivityInterface")) (let () 
    (let ()
      (let/ec jreturn
        (JR.set-field! f_progressActivity this _activity)))) (super jm_init_1 _activity)))
    (define/public (jm_isInitialized_0)
    (let ()
      (let/ec jreturn
        (if (not (eq? (JR.get-field f_progressActivity this) (NullProgressActivity.jstatic_NULL_PROGRESS_ACTIVITY)))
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
            (JR.send (JR.get-field f_progressActivity this) jm_runOnUiThread_1 (JR.get-field f_showTitleProgressBarRunnable this))))))
    (define/override (jm_end_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_END_METHOD_NAME (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_END_METHOD_NAME (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_progressActivity this) jm_runOnUiThread_1 (JR.get-field f_dismissTitleProgressBarRunnable this))
            (super jm_end_0)))))
    (define/override (jm_addPortion_3 _value _text _index)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ADD_PORTION this) _e)))])
            (super jm_addPortion_3 _value _text _index)
            (JR.set-field! f_portion this _value)
            (JR.send (JR.get-field f_progressActivity this) jm_runOnUiThread_1 (JR.get-field f_progressDialogPortionSetProgressRunnable this))))))
    (define/override (jm_addNormalPortion_2 _value _text)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ADD_PORTION this) _e)))])
            (super jm_addNormalPortion_2 _value _text)
            (JR.set-field! f_portion this _value)
            (JR.send (JR.get-field f_progressActivity this) jm_runOnUiThread_1 (JR.get-field f_progressDialogPortionSetProgressRunnable this))))))
    (define/override (jm_setValue_1 _value)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setValue" _e)))])
            (super jm_setValue_1 _value)
            (JR.send (JR.get-field f_progressActivity this) jm_runOnUiThread_1 (JR.get-field f_progressDialogSetProgressRunnable this))))))
    (define/public (jm_waitUntilDisplayed_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn (void))))))
(define (AndroidTitleProgressBar.jclassValue) AndroidTitleProgressBar%)
(JR.registerType "AndroidTitleProgressBar" AndroidTitleProgressBar%)

(JR.registerClass! AndroidTitleProgressBar% ProgressCanvas% #f)

(define (AndroidTitleProgressBar.jinit_3 this _title _backgroundBasicColor _foregroundBasicColor)
  (ProgressCanvas.jinit_3 this _title _backgroundBasicColor _foregroundBasicColor)
    (set-field! f_showTitleProgressBarRunnable this (AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jnew_2 this this))
    (set-field! f_dismissTitleProgressBarRunnable this (AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jnew_2 this this))
    (set-field! f_progressDialogPortionSetProgressRunnable this (AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jnew_2 this this))
    (set-field! f_progressDialogSetProgressRunnable this (AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jnew_2 this this))
    (set-field! f_progressActivity this (NullProgressActivity.jstatic_NULL_PROGRESS_ACTIVITY))
    (set-field! f_portion this 0)
    (let ()
      (let/ec jreturn
        (void))))
(define (AndroidTitleProgressBar.jnew_3 _title _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain ProgressCanvas%)
  (define this (new AndroidTitleProgressBar% [jclass "AndroidTitleProgressBar"]))
  (AndroidTitleProgressBar.jinit_3 this _title _backgroundBasicColor _foregroundBasicColor)
  this)

(define AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable")
    (field [f_jouter JR.null])
    (field [f_androidTitleProgressBar JR.null])
    (define/public (jm_run_0)
    (let ([_logUtil JR.null][_commonStrings JR.null][_value JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
                (set! _value (JR.castIntegral 'INT (JR.send (JR.get-field f_androidTitleProgressBar this) jm_getValue_0)))
                (JR.send (JR.get-field f_progressActivity (JR.get-field f_androidTitleProgressBar this)) jm_onTitleProgressBarSetProgress_1 _value)))))))
(define (AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jclassValue) AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable%)
(JR.registerType "AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable" AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable%)

(define (AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jinit_2 this _jouter _androidTitleProgressBar)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_androidTitleProgressBar this _androidTitleProgressBar))))
(define (AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jnew_2 _jouter _androidTitleProgressBar)
  (define this (new AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable% [jclass "AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable"]))
  (AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable.jinit_2 this _jouter _androidTitleProgressBar)
  this)


(define AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable")
    (field [f_jouter JR.null])
    (field [f_androidTitleProgressBar JR.null])
    (define/public (jm_run_0)
    (let ([_logUtil JR.null][_commonStrings JR.null][_value JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
                (set! _value (JR.castIntegral 'INT (+ (JR.send (JR.get-field f_androidTitleProgressBar this) jm_getValue_0) (JR.f32 (JR.fdiv (JR.send (JR.get-field f_androidTitleProgressBar this) jm_getMaxValue_0) (JR.get-field f_portion (JR.get-field f_androidTitleProgressBar this)))))))
                (JR.send (JR.get-field f_progressActivity (JR.get-field f_androidTitleProgressBar this)) jm_onTitleProgressBarSetProgress_1 _value)))))))
(define (AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jclassValue) AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable%)
(JR.registerType "AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable" AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable%)

(define (AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jinit_2 this _jouter _androidTitleProgressBar)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_androidTitleProgressBar this _androidTitleProgressBar))))
(define (AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jnew_2 _jouter _androidTitleProgressBar)
  (define this (new AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable% [jclass "AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable"]))
  (AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable.jinit_2 this _jouter _androidTitleProgressBar)
  this)


(define AndroidTitleProgressBar_ShowTitleProgressBarRunnable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar_ShowTitleProgressBarRunnable")
    (field [f_jouter JR.null])
    (field [f_androidTitleProgressBar JR.null])
    (define/public (jm_run_0)
    (let ([_logUtil JR.null][_commonStrings JR.null][_maxValue JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
                (set! _maxValue (JR.castIntegral 'INT (JR.send (JR.get-field f_androidTitleProgressBar this) jm_getMaxValue_0)))
                (JR.send (JR.get-field f_progressActivity (JR.get-field f_androidTitleProgressBar this)) jm_onShowTitleProgressBar_2 _maxValue #f)))))))
(define (AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jclassValue) AndroidTitleProgressBar_ShowTitleProgressBarRunnable%)
(JR.registerType "AndroidTitleProgressBar_ShowTitleProgressBarRunnable" AndroidTitleProgressBar_ShowTitleProgressBarRunnable%)

(define (AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jinit_2 this _jouter _androidTitleProgressBar)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_androidTitleProgressBar this _androidTitleProgressBar))))
(define (AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jnew_2 _jouter _androidTitleProgressBar)
  (define this (new AndroidTitleProgressBar_ShowTitleProgressBarRunnable% [jclass "AndroidTitleProgressBar_ShowTitleProgressBarRunnable"]))
  (AndroidTitleProgressBar_ShowTitleProgressBarRunnable.jinit_2 this _jouter _androidTitleProgressBar)
  this)


(define AndroidTitleProgressBar_DismissTitleProgressBarRunnable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar_DismissTitleProgressBarRunnable")
    (field [f_jouter JR.null])
    (field [f_androidTitleProgressBar JR.null])
    (define/public (jm_run_0)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
                (JR.send (JR.get-field f_progressActivity (JR.get-field f_androidTitleProgressBar this)) jm_onDismissTitleProgressBar_0)))))))
(define (AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jclassValue) AndroidTitleProgressBar_DismissTitleProgressBarRunnable%)
(JR.registerType "AndroidTitleProgressBar_DismissTitleProgressBarRunnable" AndroidTitleProgressBar_DismissTitleProgressBarRunnable%)

(define (AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jinit_2 this _jouter _androidTitleProgressBar)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_androidTitleProgressBar this _androidTitleProgressBar))))
(define (AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jnew_2 _jouter _androidTitleProgressBar)
  (define this (new AndroidTitleProgressBar_DismissTitleProgressBarRunnable% [jclass "AndroidTitleProgressBar_DismissTitleProgressBarRunnable"]))
  (AndroidTitleProgressBar_DismissTitleProgressBarRunnable.jinit_2 this _jouter _androidTitleProgressBar)
  this)




