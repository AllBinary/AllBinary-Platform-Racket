#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../android/graphics/Paint.rkt" (Paint.jnew_1 Paint.jstatic_ANTI_ALIAS_FLAG)])
(lazy-require ["../../../../android/graphics/PorterDuff.rkt" (PorterDuff.jstatic_Mode)])
(lazy-require ["../../../../android/graphics/PorterDuffColorFilter.rkt" (PorterDuffColorFilter.jnew_2)])
(provide (all-defined-out))

(define ImageModifierUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.ImageModifierUtil")
    (field [f_paint JR.null])
    (define/public (jm_setColor_4 _unusedOriginalImage _image _imageIndex _basicColor)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_paint this) jm_setColorFilter_1 (PorterDuffColorFilter.jnew_2 (JR.valueCall _basicColor 'jm_intValue_0) (JR.get-field f_SRC_IN (PorterDuff.jstatic_Mode)))))))
    (define/public (jm_changeColor_4 _unusedOriginalImage _image _imageIndex _basicColor)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_paint this) jm_setColorFilter_1 (PorterDuffColorFilter.jnew_2 (JR.valueCall _basicColor 'jm_intValue_0) (JR.get-field f_SRC_IN (PorterDuff.jstatic_Mode)))))))
    (define/public (jm_setAlpha_4 _originalImage _image _imageIndex _alphaInt)
    (let ()
      (let/ec jreturn
        (when (not (= _alphaInt (JR.send (JR.get-field f_paint this) jm_getAlpha_0)))
            (begin
            (JR.send (JR.get-field f_paint this) jm_setAlpha_1 _alphaInt))))))
    (define/public (jm_getImageArray_1 _originalImageArray)
    (let ()
      (let/ec jreturn
        (jreturn _originalImageArray))))
    (define/public (jm_handleImage_3 _imageArray _index _image)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn (void))))))
(define (ImageModifierUtil.jclassValue) ImageModifierUtil%)
(JR.registerType "ImageModifierUtil" ImageModifierUtil%)

(define (ImageModifierUtil.jinit_0 this)
    (set-field! f_paint this (Paint.jnew_1 (Paint.jstatic_ANTI_ALIAS_FLAG)))
  (void))
(define (ImageModifierUtil.jnew_0)
  (define this (new ImageModifierUtil% [jclass "ImageModifierUtil"]))
  (ImageModifierUtil.jinit_0 this)
  this)

(define (ImageModifierUtil.jm_getInstanceOrCreate_0)
    (let ()
      (let/ec jreturn
        (jreturn (ImageModifierUtil.jnew_0)))))



