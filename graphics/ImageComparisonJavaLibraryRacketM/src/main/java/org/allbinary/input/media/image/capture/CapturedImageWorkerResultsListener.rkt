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
;; package org.allbinary.input.media.image.capture

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/BasicEventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/BasicEventListenerInterface.rkt"))

(define CapturedImageWorkerResultsListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.media.image.capture.CapturedImageWorkerResultsListener")
    (define/public (jm_onCaptureEvent_1 _capturedimageworkerresultsevent)
      (raise (JR.newException "AbstractMethodError" "onCaptureEvent")))))
(define (CapturedImageWorkerResultsListener.jclassValue) CapturedImageWorkerResultsListener%)
(JR.registerType "CapturedImageWorkerResultsListener" CapturedImageWorkerResultsListener%)

(define (CapturedImageWorkerResultsListener.jinit_0 this)
  (void))
(define (CapturedImageWorkerResultsListener.jnew_0)
  (define this (new CapturedImageWorkerResultsListener% [jclass "CapturedImageWorkerResultsListener"]))
  (CapturedImageWorkerResultsListener.jinit_0 this)
  this)



