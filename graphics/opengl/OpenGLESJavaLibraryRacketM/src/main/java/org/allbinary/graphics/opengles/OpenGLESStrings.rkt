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
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define OpenGLESStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.OpenGLESStrings")
    (define/public (jm_set_1 _gl)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_initFont_3 _gl _width _height)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_update_3 _gl _width _height)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_drawChar_6 _gl _graphics _character _x _y _anchor)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_drawChars_8 _gl _graphics _data _offset _length _x _y _anchor)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_drawString_6 _gl _graphics _string _x _y _anchor)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_drawSubstring_8 _gl _graphics _string _offset _len _x _y _anchor)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_charWidth_1 _ch)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_charsWidth_3 _ch _offset _length)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_stringWidth_1 _string)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_stringWidth_3 _string _offset _len)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (OpenGLESStrings.jclassValue) OpenGLESStrings%)
(JR.registerType "OpenGLESStrings" OpenGLESStrings%)

(define (OpenGLESStrings.jinit_0 this)
  (void))
(define (OpenGLESStrings.jnew_0)
  (define this (new OpenGLESStrings% [jclass "OpenGLESStrings"]))
  (OpenGLESStrings.jinit_0 this)
  this)



