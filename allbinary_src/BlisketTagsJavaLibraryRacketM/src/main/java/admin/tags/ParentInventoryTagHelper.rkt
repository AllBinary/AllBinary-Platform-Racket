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
;; package admin.tags

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt")
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../tags/HelperTag.rkt" (HelperTag.jclassValue)])
(provide (all-defined-out))

(define ParentInventoryTagHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.ParentInventoryTagHelper")
    (define/public (jm_isValid_2 _tagClass _parentTag)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (if (JR.null? _parentTag)
            (begin
            (raise (JR.newException "Exception" "Must have parent tag.")))
            (when (not (is-a? _parentTag (HelperTag.jclassValue)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Must have at least a ")
            (JR.send _stringBuffer jm_append_1 "tags.HelperTag")
            (JR.send _stringBuffer jm_append_1 " as parent")
            (JR.send _stringBuffer jm_append_1 "and not: ")
            (JR.send _stringBuffer jm_append_1 (JR.javaClass _parentTag))
            (raise (JR.newException "Exception" (JR.send _stringBuffer jm_toString_0)))))))))))
(define (ParentInventoryTagHelper.jclassValue) ParentInventoryTagHelper%)
(JR.registerType "ParentInventoryTagHelper" ParentInventoryTagHelper%)

(define ParentInventoryTagHelper.jcell_instance 'jnone)
(define (ParentInventoryTagHelper.jstatic_instance)
  (when (eq? ParentInventoryTagHelper.jcell_instance 'jnone) (set! ParentInventoryTagHelper.jcell_instance (ParentInventoryTagHelper.jnew_0)))
  ParentInventoryTagHelper.jcell_instance)
(define (ParentInventoryTagHelper.jsetstatic_instance value) (set! ParentInventoryTagHelper.jcell_instance value))

(define (ParentInventoryTagHelper.jinit_0 this)
  (void))
(define (ParentInventoryTagHelper.jnew_0)
  (define this (new ParentInventoryTagHelper% [jclass "ParentInventoryTagHelper"]))
  (ParentInventoryTagHelper.jinit_0 this)
  this)

(define (ParentInventoryTagHelper.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ParentInventoryTagHelper.jstatic_instance)))))



