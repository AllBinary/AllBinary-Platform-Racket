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
;; package org.allbinary.logic.control.contraints.display.browser

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define DisplayInBrowserContraintsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface")
    (define/public (jm_isMountable_0)
      (raise (JR.newException "AbstractMethodError" "isMountable")))
    (define/public (jm_isFrameable_0)
      (raise (JR.newException "AbstractMethodError" "isFrameable")))
    (define/public (jm_isQuickFrameable_0)
      (raise (JR.newException "AbstractMethodError" "isQuickFrameable")))
    (define/public (jm_setMountable_1 _canBeMounted)
      (raise (JR.newException "AbstractMethodError" "setMountable")))
    (define/public (jm_setFrameable_1 _canBeFramed)
      (raise (JR.newException "AbstractMethodError" "setFrameable")))
    (define/public (jm_setQuickFrameable_1 _canBeQuickFramed)
      (raise (JR.newException "AbstractMethodError" "setQuickFrameable")))
    (define/public (jm_setMountedLink_1 _mountedLink)
      (raise (JR.newException "AbstractMethodError" "setMountedLink")))
    (define/public (jm_getMountedLink_0)
      (raise (JR.newException "AbstractMethodError" "getMountedLink")))))
(define (DisplayInBrowserContraintsInterface.jclassValue) DisplayInBrowserContraintsInterface%)
(JR.registerType "DisplayInBrowserContraintsInterface" DisplayInBrowserContraintsInterface%)

(define (DisplayInBrowserContraintsInterface.jinit_0 this)
  (void))
(define (DisplayInBrowserContraintsInterface.jnew_0)
  (define this (new DisplayInBrowserContraintsInterface% [jclass "DisplayInBrowserContraintsInterface"]))
  (DisplayInBrowserContraintsInterface.jinit_0 this)
  this)



