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
;; package org.allbinary.business.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InitInfoInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.InitInfoInterface")
    (define/public (jm_isTesting_0)
      (raise (JR.newException "AbstractMethodError" "isTesting")))
    (define/public (jm_getTesting_0)
      (raise (JR.newException "AbstractMethodError" "getTesting")))
    (define/public (jm_getTestHtmlPath_0)
      (raise (JR.newException "AbstractMethodError" "getTestHtmlPath")))
    (define/public (jm_getMainPath_0)
      (raise (JR.newException "AbstractMethodError" "getMainPath")))
    (define/public (jm_setTesting_1 _value)
      (raise (JR.newException "AbstractMethodError" "setTesting")))
    (define/public (jm_setTestHtmlPath_1 _value)
      (raise (JR.newException "AbstractMethodError" "setTestHtmlPath")))
    (define/public (jm_setMainPath_1 _value)
      (raise (JR.newException "AbstractMethodError" "setMainPath")))
    (define/public (jm_isTestingValid_1 _testing)
      (raise (JR.newException "AbstractMethodError" "isTestingValid")))
    (define/public (jm_isTestHtmlPathValid_1 _value)
      (raise (JR.newException "AbstractMethodError" "isTestHtmlPathValid")))
    (define/public (jm_isMainPathValid_1 _value)
      (raise (JR.newException "AbstractMethodError" "isMainPathValid")))))
(define (InitInfoInterface.jclassValue) InitInfoInterface%)
(JR.registerType "InitInfoInterface" InitInfoInterface%)

(define (InitInfoInterface.jinit_0 this)
  (void))
(define (InitInfoInterface.jnew_0)
  (define this (new InitInfoInterface% [jclass "InitInfoInterface"]))
  (InitInfoInterface.jinit_0 this)
  this)



