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
;; package org.allbinary.business.category

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNodeNoThrow_2)])
(lazy-require ["../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/apache/commons/lang3/StringUtils.rkt" (StringUtils.jm_countMatches_2)])
(lazy-require ["./CategoryData.rkt" (CategoryData.jm_getInstance_0)])
(provide (all-defined-out))

(define CategoryUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.CategoryUtil")))
(define (CategoryUtil.jclassValue) CategoryUtil%)
(JR.registerType "CategoryUtil" CategoryUtil%)

(define (CategoryUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CategoryUtil.jnew_0)
  (define this (new CategoryUtil% [jclass "CategoryUtil"]))
  (CategoryUtil.jinit_0 this)
  this)

(define (CategoryUtil.jm_getPathLevel_1 _categoryPath)
    (let ([_count JR.null])
      (let/ec jreturn
        (set! _count (StringUtils.jm_countMatches_2 (JR.send _categoryPath jm_toString_0) (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0))))
        (jreturn _count))))

(define (CategoryUtil.jm_getNameFromNode_1 _node)
    (let ([_attributes JR.null][_attrNode JR.null][_labelNode JR.null])
      (let/ec jreturn
        (set! _attributes (JR.send _node jm_getAttributes_0))
        (set! _attrNode (JR.send _attributes jm_getNamedItem_1 (JR.get-field f_LABEL (CategoryData.jm_getInstance_0))))
        (if (not (JR.null? _attrNode))
            (begin
            (jreturn (JR.send _attrNode jm_getValue_0)))
            (begin
            (set! _labelNode (DomSearchHelper.jm_getNodeNoThrow_2 (JR.get-field f_LABEL (CategoryData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)))
            (when (not (JR.null? _labelNode))
                (begin
                (jreturn (DomNodeHelper.jm_getTextNodeValue_1 _labelNode))))))
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))



