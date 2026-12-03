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
    (super-new)))
(define (TouchButtonUpgradeResource.jclassValue) TouchButtonUpgradeResource%)

(define TouchButtonUpgradeResource.jcell_instance 'jnone)
(define (TouchButtonUpgradeResource.jstatic_instance)
  (when (eq? TouchButtonUpgradeResource.jcell_instance 'jnone) (set! TouchButtonUpgradeResource.jcell_instance (TouchButtonUpgradeResource.jnew_0)))
  TouchButtonUpgradeResource.jcell_instance)
(define (TouchButtonUpgradeResource.jsetstatic_instance value) (set! TouchButtonUpgradeResource.jcell_instance value))

(define (TouchButtonUpgradeResource.jinit_0 this)
  (JR.superInit this 'jsuper_2 "/touch_button_upgrade_64_by_64.png" "/touch_button_upgrade_hint_64_by_64.png")
    (let ()
      (let/ec jreturn
        (void))))
(define (TouchButtonUpgradeResource.jnew_0)
  (define this (new TouchButtonUpgradeResource% [jclass "TouchButtonUpgradeResource"]))
  (TouchButtonUpgradeResource.jinit_0 this)
  this)

(define (TouchButtonUpgradeResource.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TouchButtonUpgradeResource.jstatic_instance)))))



