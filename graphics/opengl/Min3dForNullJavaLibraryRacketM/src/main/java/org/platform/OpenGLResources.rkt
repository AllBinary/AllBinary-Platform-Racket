#lang racket/base
;; Generated Code Do Not Modify
;; package org.platform

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/io/InputStream.rkt")
(provide (all-defined-out))

(define OpenGLResources%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.platform.OpenGLResources")
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isExcluded_1 _name)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getIdentifier_3 _name _defType _defPackage)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_openRawResource_1 _id)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_openRawResourceFromName_1 _resourceName)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getResourceAsStream_1 _resourceName)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getPackageName_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (OpenGLResources.jclassValue) OpenGLResources%)
(JR.registerType "OpenGLResources" OpenGLResources%)

(define OpenGLResources.jcell_instance 'jnone)
(define (OpenGLResources.jstatic_instance)
  (when (eq? OpenGLResources.jcell_instance 'jnone) (set! OpenGLResources.jcell_instance (OpenGLResources.jnew_0)))
  OpenGLResources.jcell_instance)
(define (OpenGLResources.jsetstatic_instance value) (set! OpenGLResources.jcell_instance value))

(define (OpenGLResources.jinit_0 this)
  (void))
(define (OpenGLResources.jnew_0)
  (define this (new OpenGLResources% [jclass "OpenGLResources"]))
  (OpenGLResources.jinit_0 this)
  this)

(define (OpenGLResources.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLResources.jstatic_instance)))))



