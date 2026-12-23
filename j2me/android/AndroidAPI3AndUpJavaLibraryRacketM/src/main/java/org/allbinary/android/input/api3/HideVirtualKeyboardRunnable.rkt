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
;; package org.allbinary.android.input.api3

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/Runnable.rkt")
(lazy-require ["../../../../../android/content/Context.rkt" (Context.jstatic_INPUT_METHOD_SERVICE)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define HideVirtualKeyboardRunnable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.api3.HideVirtualKeyboardRunnable")
    (field [f_logUtil JR.null])
    (field [f_activity JR.null])
    (define/public (jm_run_0)
    (let ([_commonStrings JR.null][_inputMethodManager JR.null][_viewCompositeInterface JR.null][_view JR.null][_token JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
            (set! _inputMethodManager (JR.send (JR.get-field f_activity this) jm_getSystemService_1 (Context.jstatic_INPUT_METHOD_SERVICE)))
            (set! _viewCompositeInterface (JR.get-field f_activity this))
            (when (JR.null? _viewCompositeInterface)
                (begin
                (ForcedLogUtil.jm_log_2 "Activity Null" this)))
            (set! _view (JR.send _viewCompositeInterface jm_getView_0))
            (when (JR.null? (JR.send _view jm_getWindowToken_0))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window" this (JR.get-field f_RUN _commonStrings))
                (jreturn (void))))
            (set! _token (JR.send _view jm_getWindowToken_0))
            (JR.send _inputMethodManager jm_hideSoftInputFromWindow_2 _token 0)))))))
(define (HideVirtualKeyboardRunnable.jclassValue) HideVirtualKeyboardRunnable%)
(JR.registerType "HideVirtualKeyboardRunnable" HideVirtualKeyboardRunnable%)

(define (HideVirtualKeyboardRunnable.jinit_1 this _activity)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_activity this _activity))))
(define (HideVirtualKeyboardRunnable.jnew_1 _activity)
  (define this (new HideVirtualKeyboardRunnable% [jclass "HideVirtualKeyboardRunnable"]))
  (HideVirtualKeyboardRunnable.jinit_1 this _activity)
  this)



