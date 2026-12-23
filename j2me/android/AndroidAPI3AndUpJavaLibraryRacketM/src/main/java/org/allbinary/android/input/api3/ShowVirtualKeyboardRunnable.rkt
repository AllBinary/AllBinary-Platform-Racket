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
(lazy-require ["../../../../../android/view/inputmethod/InputMethodManager.rkt" (InputMethodManager.jstatic_SHOW_FORCED)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ShowVirtualKeyboardRunnable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.api3.ShowVirtualKeyboardRunnable")
    (field [f_logUtil JR.null])
    (field [f_activity JR.null])
    (define/public (jm_run_0)
    (let ([_inputMethodManager JR.null][_viewCompositeInterface JR.null][_view JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)))])
            (set! _inputMethodManager (JR.send (JR.get-field f_activity this) jm_getSystemService_1 (Context.jstatic_INPUT_METHOD_SERVICE)))
            (set! _viewCompositeInterface (JR.get-field f_activity this))
            (when (JR.null? _viewCompositeInterface)
                (begin
                (ForcedLogUtil.jm_log_2 "Activity Null" this)))
            (set! _view (JR.send _viewCompositeInterface jm_getView_0))
            (JR.send _inputMethodManager jm_toggleSoftInputFromWindow_3 (JR.send _view jm_getWindowToken_0) (InputMethodManager.jstatic_SHOW_FORCED) 0)))))))
(define (ShowVirtualKeyboardRunnable.jclassValue) ShowVirtualKeyboardRunnable%)
(JR.registerType "ShowVirtualKeyboardRunnable" ShowVirtualKeyboardRunnable%)

(define (ShowVirtualKeyboardRunnable.jinit_1 this _activity)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_activity this _activity))))
(define (ShowVirtualKeyboardRunnable.jnew_1 _activity)
  (define this (new ShowVirtualKeyboardRunnable% [jclass "ShowVirtualKeyboardRunnable"]))
  (ShowVirtualKeyboardRunnable.jinit_1 this _activity)
  this)



