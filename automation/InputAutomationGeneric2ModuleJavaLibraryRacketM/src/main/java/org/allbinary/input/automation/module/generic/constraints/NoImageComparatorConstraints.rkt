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
;; package org.allbinary.input.automation.module.generic.constraints

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/awt/Color.rkt"
  "../../../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../../../org/allbinary/input/automation/module/ImageComparatorConstraints.rkt"
  "../../../../../../../java/lang/Integer.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/input/automation/module/ImageComparatorConstraints.rkt"))

(define NoImageComparatorConstraints%
  (class ImageComparatorConstraints%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.constraints.NoImageComparatorConstraints")
    (define/override (jm_isColorAllowed_3 _frame _point _color)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/override (jm_isImageValid_1 _bufferedImage)
    (let ()
      (let/ec jreturn
        (jreturn #t))))))
(define (NoImageComparatorConstraints.jclassValue) NoImageComparatorConstraints%)
(JR.registerType "NoImageComparatorConstraints" NoImageComparatorConstraints%)

(JR.registerClass! NoImageComparatorConstraints% ImageComparatorConstraints% #f)

(define (NoImageComparatorConstraints.jinit_0 this)
  (ImageComparatorConstraints.jinit_1 this 1)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setMaxNonMatchingPixelDeltas_1 (Integer.jstatic_MAX_VALUE)))))
(define (NoImageComparatorConstraints.jnew_0)
  (JR.clinitChain ImageComparatorConstraints%)
  (define this (new NoImageComparatorConstraints% [jclass "NoImageComparatorConstraints"]))
  (NoImageComparatorConstraints.jinit_0 this)
  this)



