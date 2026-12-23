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
;; package tags.transform.info

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../admin/tags/TableTag.rkt")
(lazy-require ["../../../taghelpers/transform/info/TransformInfoHelperFactory.rkt" (TransformInfoHelperFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../admin/tags/TableTag.rkt"))

(define TransformInfoTableTag%
  (class TableTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.transform.info.TransformInfoTableTag")))
(define (TransformInfoTableTag.jclassValue) TransformInfoTableTag%)
(JR.registerType "TransformInfoTableTag" TransformInfoTableTag%)

(JR.registerClass! TransformInfoTableTag% TableTag% #f)

(define (TransformInfoTableTag.jinit_0 this)
  (TableTag.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTagHelperFactory_1 (TransformInfoHelperFactory.jnew_0)))))
(define (TransformInfoTableTag.jnew_0)
  (JR.clinitChain TableTag%)
  (define this (new TransformInfoTableTag% [jclass "TransformInfoTableTag"]))
  (TransformInfoTableTag.jinit_0 this)
  this)



