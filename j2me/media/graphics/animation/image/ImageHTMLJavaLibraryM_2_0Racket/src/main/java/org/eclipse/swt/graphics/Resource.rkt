#lang racket/base
;; Generated Code Do Not Modify
;; package org.eclipse.swt.graphics

(require racket/class (rename-in "../../../../swt-lazy.rkt" [JR.lazy-require lazy-require])
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define Resource%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.eclipse.swt.graphics.Resource")
    (define/public (jm_dispose_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isDisposed_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))))
(define (Resource.jclassValue) Resource%)
(JR.registerType "Resource" Resource%)

(define (Resource.jinit_0 this)
  (void))
(define (Resource.jnew_0)
  (define this (new Resource% [jclass "Resource"]))
  (Resource.jinit_0 this)
  this)



