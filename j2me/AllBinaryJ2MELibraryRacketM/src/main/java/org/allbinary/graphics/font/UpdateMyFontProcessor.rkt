#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.graphics.font

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./MyFontProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./MyFontProcessor.rkt"))

(define UpdateMyFontProcessor%
  (class MyFontProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.font.UpdateMyFontProcessor")
    (field [f_updateMeasurementProcessor JR.null])
    (define/override (jm_process_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_updateMeasurementProcessor this) jm_updateMeasurement_1 _graphics))))))
(define (UpdateMyFontProcessor.jclassValue) UpdateMyFontProcessor%)
(JR.registerType "UpdateMyFontProcessor" UpdateMyFontProcessor%)

(JR.registerClass! UpdateMyFontProcessor% MyFontProcessor% #f)

(define (UpdateMyFontProcessor.jinit_1 this _keyValueDrawCharArray)
  (MyFontProcessor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_updateMeasurementProcessor this _keyValueDrawCharArray))))
(define (UpdateMyFontProcessor.jnew_1 _keyValueDrawCharArray)
  (JR.clinitChain MyFontProcessor%)
  (define this (new UpdateMyFontProcessor% [jclass "UpdateMyFontProcessor"]))
  (UpdateMyFontProcessor.jinit_1 this _keyValueDrawCharArray)
  this)



