#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2007 AllBinary 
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
;; package org.allbinary.game.input.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/input/motion/button/TouchButtonResource.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/input/motion/button/TouchButtonResource.rkt"))

(define TouchButtonUpgradeResource%
  (class TouchButtonResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.resource.TouchButtonUpgradeResource")))
(define (TouchButtonUpgradeResource.jclassValue) TouchButtonUpgradeResource%)
(JR.registerType "TouchButtonUpgradeResource" TouchButtonUpgradeResource%)

(JR.registerClass! TouchButtonUpgradeResource% TouchButtonResource% #f)

(define TouchButtonUpgradeResource.jcell_instance 'jnone)
(define (TouchButtonUpgradeResource.jstatic_instance)
  (JR.clinitChain TouchButtonResource%)
  (when (eq? TouchButtonUpgradeResource.jcell_instance 'jnone) (set! TouchButtonUpgradeResource.jcell_instance (TouchButtonUpgradeResource.jnew_0)))
  TouchButtonUpgradeResource.jcell_instance)
(define (TouchButtonUpgradeResource.jsetstatic_instance value)
  (JR.clinitChain TouchButtonResource%) (set! TouchButtonUpgradeResource.jcell_instance value))

(define (TouchButtonUpgradeResource.jinit_0 this)
  (TouchButtonResource.jinit_2 this "/touch_button_upgrade_64_by_64.png" "/touch_button_upgrade_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonUpgradeResource.jnew_0)
  (JR.clinitChain TouchButtonResource%)
  (define this (new TouchButtonUpgradeResource% [jclass "TouchButtonUpgradeResource"]))
  (TouchButtonUpgradeResource.jinit_0 this)
  this)

(define (TouchButtonUpgradeResource.jm_getInstance_0)
  (JR.clinitChain TouchButtonResource%)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonUpgradeResource.jstatic_instance)))))



