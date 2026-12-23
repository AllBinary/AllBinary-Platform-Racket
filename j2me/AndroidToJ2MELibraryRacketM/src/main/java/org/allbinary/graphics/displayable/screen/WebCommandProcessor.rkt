#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.graphics.displayable.screen

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../android/content/Intent.rkt" (Intent.jnew_2 Intent.jstatic_FLAG_ACTIVITY_NEW_TASK)])
(lazy-require ["../../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./AboutCommandProcessor.rkt" (AboutCommandProcessor.jm_getInstance_0)])
(provide (all-defined-out))

(define WebCommandProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.displayable.screen.WebCommandProcessor")
    (field [f_logUtil JR.null])
    (field [f_aboutCommandProcessor JR.null])
    (field [f_WEB_VIEW_ACTIVITY JR.null])
    (field [f_list JR.null])
    (define/public (jm_process_3 _midletCommandListener _command _canvas)
    (let ([_context JR.null][_intent JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "ClassNotFoundException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "process" _e)))])
            (set! _context (JR.send (JR.get-field f_aboutCommandProcessor this) jm_getContext_0))
            (set! _intent (Intent.jnew_2 _context (JR.send (JR.send (TsUtil.jm_getInstance_0) jm_getClassClassLoader_1 this) jm_loadClass_1 (JR.get-field f_WEB_VIEW_ACTIVITY this))))
            (JR.send _intent jm_putExtra_2 (JR.get-field f_URL (JR.get-field f_aboutCommandProcessor this)) (JR.send (JR.get-field f_list this) jm_removeAt_1 0))
            (JR.send _intent jm_setFlags_1 (Intent.jstatic_FLAG_ACTIVITY_NEW_TASK))
            (JR.send _context jm_startActivity_1 _intent)))))))
(define (WebCommandProcessor.jclassValue) WebCommandProcessor%)
(JR.registerType "WebCommandProcessor" WebCommandProcessor%)

(define WebCommandProcessor.jcell_instance 'jnone)
(define (WebCommandProcessor.jstatic_instance)
  (when (eq? WebCommandProcessor.jcell_instance 'jnone) (set! WebCommandProcessor.jcell_instance (WebCommandProcessor.jnew_0)))
  WebCommandProcessor.jcell_instance)
(define (WebCommandProcessor.jsetstatic_instance value) (set! WebCommandProcessor.jcell_instance value))

(define (WebCommandProcessor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_aboutCommandProcessor this (AboutCommandProcessor.jm_getInstance_0))
    (set-field! f_WEB_VIEW_ACTIVITY this "org.allbinary.android.activity.WebViewActivity")
    (set-field! f_list this (BasicArrayListD.jnew_0))
  (void))
(define (WebCommandProcessor.jnew_0)
  (define this (new WebCommandProcessor% [jclass "WebCommandProcessor"]))
  (WebCommandProcessor.jinit_0 this)
  this)

(define (WebCommandProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (WebCommandProcessor.jstatic_instance)))))



