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
;; package org.allbinary.logic.communication.http.request.session

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/lang/Integer.rkt")
(provide (all-defined-out))

(define WeblisketSessionInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface")
    (define/public (jm_clear_0)
      (raise (JR.newException "AbstractMethodError" "clear")))
    (define/public (jm_getAttempts_0)
      (raise (JR.newException "AbstractMethodError" "getAttempts")))
    (define/public (jm_getAuthentication_0)
      (raise (JR.newException "AbstractMethodError" "getAuthentication")))
    (define/public (jm_getCreationTime_0)
      (raise (JR.newException "AbstractMethodError" "getCreationTime")))
    (define/public (jm_getId_0)
      (raise (JR.newException "AbstractMethodError" "getId")))
    (define/public (jm_getLastAccessedTime_0)
      (raise (JR.newException "AbstractMethodError" "getLastAccessedTime")))
    (define/public (jm_getOrder_0)
      (raise (JR.newException "AbstractMethodError" "getOrder")))
    (define/public (jm_getPassword_0)
      (raise (JR.newException "AbstractMethodError" "getPassword")))
    (define/public (jm_getPaymentMethod_0)
      (raise (JR.newException "AbstractMethodError" "getPaymentMethod")))
    (define/public (jm_getRole_0)
      (raise (JR.newException "AbstractMethodError" "getRole")))
    (define/public (jm_getStoreName_0)
      (raise (JR.newException "AbstractMethodError" "getStoreName")))
    (define/public (jm_getTimeout_0)
      (raise (JR.newException "AbstractMethodError" "getTimeout")))
    (define/public (jm_getUserName_0)
      (raise (JR.newException "AbstractMethodError" "getUserName")))
    (define/public (jm_getWebAppPath_0)
      (raise (JR.newException "AbstractMethodError" "getWebAppPath")))
    (define/public (jm_removeBasket_0)
      (raise (JR.newException "AbstractMethodError" "removeBasket")))
    (define/public (jm_setAttempts_1 _value)
      (raise (JR.newException "AbstractMethodError" "setAttempts")))
    (define/public (jm_setAuthenticated_0)
      (raise (JR.newException "AbstractMethodError" "setAuthenticated")))
    (define/public (jm_setAuthenticated_1 _value)
      (raise (JR.newException "AbstractMethodError" "setAuthenticated")))
    (define/public (jm_setPassword_1 _password)
      (raise (JR.newException "AbstractMethodError" "setPassword")))
    (define/public (jm_setPaymentMethod_1 _value)
      (raise (JR.newException "AbstractMethodError" "setPaymentMethod")))
    (define/public (jm_setRole_1 _aRole)
      (raise (JR.newException "AbstractMethodError" "setRole")))
    (define/public (jm_setStoreName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setStoreName")))
    (define/public (jm_setTimeout_1 _value)
      (raise (JR.newException "AbstractMethodError" "setTimeout")))
    (define/public (jm_setUserName_1 _userName)
      (raise (JR.newException "AbstractMethodError" "setUserName")))))
(define (WeblisketSessionInterface.jclassValue) WeblisketSessionInterface%)
(JR.registerType "WeblisketSessionInterface" WeblisketSessionInterface%)

(define (WeblisketSessionInterface.jinit_0 this)
  (void))
(define (WeblisketSessionInterface.jnew_0)
  (define this (new WeblisketSessionInterface% [jclass "WeblisketSessionInterface"]))
  (WeblisketSessionInterface.jinit_0 this)
  this)



