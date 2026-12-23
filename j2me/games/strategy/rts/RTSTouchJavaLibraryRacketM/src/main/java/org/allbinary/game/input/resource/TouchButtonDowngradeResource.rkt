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

(define TouchButtonDowngradeResource%
  (class TouchButtonResource%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.resource.TouchButtonDowngradeResource")))
(define (TouchButtonDowngradeResource.jclassValue) TouchButtonDowngradeResource%)
(JR.registerType "TouchButtonDowngradeResource" TouchButtonDowngradeResource%)

(JR.registerClass! TouchButtonDowngradeResource% TouchButtonResource% #f)

(define TouchButtonDowngradeResource.jcell_instance 'jnone)
(define (TouchButtonDowngradeResource.jstatic_instance)
  (JR.clinitChain TouchButtonResource%)
  (when (eq? TouchButtonDowngradeResource.jcell_instance 'jnone) (set! TouchButtonDowngradeResource.jcell_instance (TouchButtonDowngradeResource.jnew_0)))
  TouchButtonDowngradeResource.jcell_instance)
(define (TouchButtonDowngradeResource.jsetstatic_instance value)
  (JR.clinitChain TouchButtonResource%) (set! TouchButtonDowngradeResource.jcell_instance value))

(define (TouchButtonDowngradeResource.jinit_0 this)
  (TouchButtonResource.jinit_2 this "/touch_button_downgrade_64_by_64.png" "/touch_button_downgrade_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonDowngradeResource.jnew_0)
  (JR.clinitChain TouchButtonResource%)
  (define this (new TouchButtonDowngradeResource% [jclass "TouchButtonDowngradeResource"]))
  (TouchButtonDowngradeResource.jinit_0 this)
  this)

(define (TouchButtonDowngradeResource.jm_getInstance_0)
  (JR.clinitChain TouchButtonResource%)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonDowngradeResource.jstatic_instance)))))



