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
;; package org.allbinary.media.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Integer.rkt")
(provide (all-defined-out))

(define ImageUnifierProperties%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageUnifierProperties")
    (field [f_rows JR.null])
    (field [f_columns JR.null])
    (field [f_imageUnifierCell JR.null])
    (define/public (jm_getWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (* (JR.i32 (JR.toIntegral (JR.send this jm_getColumns_0))) (JR.valueCall (JR.send (JR.send this jm_getImageUnifierCell_0) jm_getWidth_0) 'jm_intValue_0)))))))
    (define/public (jm_getHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (* (JR.i32 (JR.toIntegral (JR.send this jm_getRows_0))) (JR.valueCall (JR.send (JR.send this jm_getImageUnifierCell_0) jm_getHeight_0) 'jm_intValue_0)))))))
    (define/public (jm_getRows_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rows this)))))
    (define/public (jm_setRows_1 _rows)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rows this _rows))))
    (define/public (jm_getColumns_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_columns this)))))
    (define/public (jm_setColumns_1 _columns)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_columns this _columns))))
    (define/public (jm_getImageUnifierCell_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageUnifierCell this)))))
    (define/public (jm_setImageUnifierCell_1 _imageUnifierCell)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageUnifierCell this _imageUnifierCell))))))
(define (ImageUnifierProperties.jclassValue) ImageUnifierProperties%)
(JR.registerType "ImageUnifierProperties" ImageUnifierProperties%)

(define (ImageUnifierProperties.jinit_0 this)
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (ImageUnifierProperties.jnew_0)
  (define this (new ImageUnifierProperties% [jclass "ImageUnifierProperties"]))
  (ImageUnifierProperties.jinit_0 this)
  this)



