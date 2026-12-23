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
;; package org.allbinary.input.automation

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/Map.rkt")
(provide (all-defined-out))

(define RemoteFramework%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.RemoteFramework")
    (define/public (jm_connect_1 _host)
      (raise (JR.newException "AbstractMethodError" "connect")))
    (define/public (jm_disconnect_1 _bc)
      (raise (JR.newException "AbstractMethodError" "disconnect")))
    (define/public (jm_getSystemProperties_1 _bc)
      (raise (JR.newException "AbstractMethodError" "getSystemProperties")))))
(define (RemoteFramework.jclassValue) RemoteFramework%)
(JR.registerType "RemoteFramework" RemoteFramework%)

(define (RemoteFramework.jinit_0 this)
  (void))
(define (RemoteFramework.jnew_0)
  (define this (new RemoteFramework% [jclass "RemoteFramework"]))
  (RemoteFramework.jinit_0 this)
  this)



