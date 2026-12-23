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
;; package org.allbinary.input.automation.module.generic

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/Long.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define CaptureWorkerUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.CaptureWorkerUtil")
    (field [f_logUtil JR.null])))
(define (CaptureWorkerUtil.jclassValue) CaptureWorkerUtil%)
(JR.registerType "CaptureWorkerUtil" CaptureWorkerUtil%)

(define (CaptureWorkerUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (CaptureWorkerUtil.jnew_0)
  (define this (new CaptureWorkerUtil% [jclass "CaptureWorkerUtil"]))
  (CaptureWorkerUtil.jinit_0 this)
  this)

(define (CaptureWorkerUtil.jm_processProfileActionConditions_2 _vector _frame)
    (let ([_logUtil JR.null][_commonStrings JR.null][_size JR.null][_profileActionConditionInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonStrings) "CaptureWorkerUtil" "processProfileActionConditions")
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _profileActionConditionInterface (JR.send _vector jm_get_1 _index))
            (if (JR.send _profileActionConditionInterface jm_shouldProcess_1 _frame)
                (begin
                (JR.send _profileActionConditionInterface jm_process_1 _frame))
                (begin
                (void))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))



