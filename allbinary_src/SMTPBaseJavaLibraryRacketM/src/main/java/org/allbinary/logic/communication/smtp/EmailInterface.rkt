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
;; package org.allbinary.logic.communication.smtp

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface.rkt"))

(define EmailInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.EmailInterface")
    (define/public (jm_getDebugInfo_0)
      (raise (JR.newException "AbstractMethodError" "getDebugInfo")))
    (define/public (jm_getMimeMessage_0)
      (raise (JR.newException "AbstractMethodError" "getMimeMessage")))
    (define/public (jm_log_0)
      (raise (JR.newException "AbstractMethodError" "log")))))
(define (EmailInterface.jclassValue) EmailInterface%)
(JR.registerType "EmailInterface" EmailInterface%)

(define (EmailInterface.jinit_0 this)
  (void))
(define (EmailInterface.jnew_0)
  (define this (new EmailInterface% [jclass "EmailInterface"]))
  (EmailInterface.jinit_0 this)
  this)



