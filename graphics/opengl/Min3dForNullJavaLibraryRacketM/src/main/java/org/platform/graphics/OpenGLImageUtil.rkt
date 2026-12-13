#lang racket/base
;; Generated Code Do Not Modify
;; package org.platform.graphics

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/image/opengles/OpenGLImageUtilBase.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/image/opengles/OpenGLImageUtilBase.rkt"))

(define OpenGLImageUtil%
  (class OpenGLImageUtilBase%
    (super-new)
    (define/override (jm_getClass_0) "org.platform.graphics.OpenGLImageUtil")))
(define (OpenGLImageUtil.jclassValue) OpenGLImageUtil%)
(JR.registerType "OpenGLImageUtil" OpenGLImageUtil%)

(JR.registerClass! OpenGLImageUtil% OpenGLImageUtilBase% #f)

(define OpenGLImageUtil.jcell_instance 'jnone)
(define (OpenGLImageUtil.jstatic_instance)
  (JR.clinitChain OpenGLImageUtilBase%)
  (when (eq? OpenGLImageUtil.jcell_instance 'jnone) (set! OpenGLImageUtil.jcell_instance (OpenGLImageUtil.jnew_0)))
  OpenGLImageUtil.jcell_instance)
(define (OpenGLImageUtil.jsetstatic_instance value)
  (JR.clinitChain OpenGLImageUtilBase%) (set! OpenGLImageUtil.jcell_instance value))

(define (OpenGLImageUtil.jinit_0 this)
  (OpenGLImageUtilBase.jinit_0 this)
  (void))
(define (OpenGLImageUtil.jnew_0)
  (JR.clinitChain OpenGLImageUtilBase%)
  (define this (new OpenGLImageUtil% [jclass "OpenGLImageUtil"]))
  (OpenGLImageUtil.jinit_0 this)
  this)

(define (OpenGLImageUtil.jm_getInstance_0)
  (JR.clinitChain OpenGLImageUtilBase%)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLImageUtil.jstatic_instance)))))



