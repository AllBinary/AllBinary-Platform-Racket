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
;; package org.allbinary.image.gui

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/awt/image/BufferedImage.rkt")
(provide (all-defined-out))

(define ImageIconUnique%
  (class ImageIcon%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.gui.ImageIconUnique")
    (field [f_id 0])
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_id this)))))
    (define/public (jm_setId_1 _id)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this _id))))))
(define (ImageIconUnique.jclassValue) ImageIconUnique%)
(JR.registerType "ImageIconUnique" ImageIconUnique%)

(define (ImageIconUnique.jinit_2 this _bufferedImage _index)
  (JR.superInit this 'jsuper_1 _bufferedImage)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setId_1 _index))))
(define (ImageIconUnique.jnew_2 _bufferedImage _index)
  (define this (new ImageIconUnique% [jclass "ImageIconUnique"]))
  (ImageIconUnique.jinit_2 this _bufferedImage _index)
  this)



