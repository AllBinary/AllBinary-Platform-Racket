#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define RTSInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.RTSInterface")
    (define/public (jm_isSelfUpgradeable_0)
      (raise (JR.newException "AbstractMethodError" "isSelfUpgradeable")))
    (define/public (jm_isCompleted_0)
      (raise (JR.newException "AbstractMethodError" "isCompleted")))
    (define/public (jm_getPercentComplete_0)
      (raise (JR.newException "AbstractMethodError" "getPercentComplete")))
    (define/public (jm_getLevel_0)
      (raise (JR.newException "AbstractMethodError" "getLevel")))
    (define/public (jm_getMaxLevel_0)
      (raise (JR.newException "AbstractMethodError" "getMaxLevel")))
    (define/public (jm_getCost_0)
      (raise (JR.newException "AbstractMethodError" "getCost")))
    (define/public (jm_downgrade_0)
      (raise (JR.newException "AbstractMethodError" "downgrade")))
    (define/public (jm_getDowngradeCost_0)
      (raise (JR.newException "AbstractMethodError" "getDowngradeCost")))
    (define/public (jm_isDowngradeable_0)
      (raise (JR.newException "AbstractMethodError" "isDowngradeable")))
    (define/public (jm_getUpgradeCost_0)
      (raise (JR.newException "AbstractMethodError" "getUpgradeCost")))
    (define/public (jm_isUpgradeable_0)
      (raise (JR.newException "AbstractMethodError" "isUpgradeable")))
    (define/public (jm_upgrade_0)
      (raise (JR.newException "AbstractMethodError" "upgrade")))))
(define (RTSInterface.jclassValue) RTSInterface%)
(JR.registerType "RTSInterface" RTSInterface%)

(define (RTSInterface.jinit_0 this)
  (void))
(define (RTSInterface.jnew_0)
  (define this (new RTSInterface% [jclass "RTSInterface"]))
  (RTSInterface.jinit_0 this)
  this)



