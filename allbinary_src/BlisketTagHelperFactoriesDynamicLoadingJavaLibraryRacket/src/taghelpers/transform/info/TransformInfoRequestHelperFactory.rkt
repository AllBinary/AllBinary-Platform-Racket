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
;; package taghelpers.transform.info

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/HashMap.rkt"
  "../../../admin/taghelpers/TagHelperFactoryInterface.rkt")
(lazy-require ["../../../admin/taghelpers/HelperFactory.rkt" (HelperFactory.jm_getInstance_4)])
(provide (all-defined-out))
(provide (all-from-out "../../../admin/taghelpers/TagHelperFactoryInterface.rkt"))

(define TransformInfoRequestHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "taghelpers.transform.info.TransformInfoRequestHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (TransformInfoRequestHelperFactory.jstatic_FACTORYNAME) (TransformInfoRequestHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (TransformInfoRequestHelperFactory.jclassValue) TransformInfoRequestHelperFactory%)
(JR.registerType "TransformInfoRequestHelperFactory" TransformInfoRequestHelperFactory%)

(define TransformInfoRequestHelperFactory.jcell_CLASSNAME 'jnone)
(define (TransformInfoRequestHelperFactory.jstatic_CLASSNAME)
  (when (eq? TransformInfoRequestHelperFactory.jcell_CLASSNAME 'jnone) (set! TransformInfoRequestHelperFactory.jcell_CLASSNAME "taghelpers.transform.info.TransformInfoRequestHelper"))
  TransformInfoRequestHelperFactory.jcell_CLASSNAME)
(define (TransformInfoRequestHelperFactory.jsetstatic_CLASSNAME value) (set! TransformInfoRequestHelperFactory.jcell_CLASSNAME value))

(define TransformInfoRequestHelperFactory.jcell_FACTORYNAME 'jnone)
(define (TransformInfoRequestHelperFactory.jstatic_FACTORYNAME)
  (when (eq? TransformInfoRequestHelperFactory.jcell_FACTORYNAME 'jnone) (set! TransformInfoRequestHelperFactory.jcell_FACTORYNAME "TransformInfoRequestHelperFactory"))
  TransformInfoRequestHelperFactory.jcell_FACTORYNAME)
(define (TransformInfoRequestHelperFactory.jsetstatic_FACTORYNAME value) (set! TransformInfoRequestHelperFactory.jcell_FACTORYNAME value))

(define (TransformInfoRequestHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoRequestHelperFactory.jnew_0)
  (define this (new TransformInfoRequestHelperFactory% [jclass "TransformInfoRequestHelperFactory"]))
  (TransformInfoRequestHelperFactory.jinit_0 this)
  this)



