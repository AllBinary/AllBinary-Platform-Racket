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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "./TransformInfoDomNode.rkt")
(lazy-require ["./TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoDomNode.rkt"))
(provide (all-from-out "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define TransformInfoDomNodeView%
  (class TransformInfoDomNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView")
    (define/public (jm_toXmlNode_1 _document)
    (let ([_transformInfoData JR.null][_subViewNode JR.null][_viewNameAttr JR.null][_componentNodeAttributes JR.null][_mappedNameAttr JR.null])
      (let/ec jreturn
        (set! _transformInfoData (TransformInfoData.jm_getInstance_0))
        (set! _subViewNode (JR.send _document jm_createElement_1 (JR.get-field f_NAME _transformInfoData)))
        (set! _viewNameAttr (JR.send _document jm_createAttribute_1 (JR.get-field f_NAME _transformInfoData)))
        (JR.send _viewNameAttr jm_setValue_1 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0))
        (set! _componentNodeAttributes (JR.send _subViewNode jm_getAttributes_0))
        (JR.send _componentNodeAttributes jm_setNamedItem_1 _viewNameAttr)
        (when (not (JR.null? (JR.send this jm_getMappedName_0)))
            (begin
            (set! _mappedNameAttr (JR.send _document jm_createAttribute_1 (JR.get-field f_MAPPED _transformInfoData)))
            (JR.send _mappedNameAttr jm_setValue_1 (JR.send this jm_getMappedName_0))
            (JR.send _componentNodeAttributes jm_setNamedItem_1 _mappedNameAttr)))
        (jreturn _subViewNode))))))
(define (TransformInfoDomNodeView.jclassValue) TransformInfoDomNodeView%)
(JR.registerType "TransformInfoDomNodeView" TransformInfoDomNodeView%)

(JR.registerClass! TransformInfoDomNodeView% TransformInfoDomNode% #f)

(define (TransformInfoDomNodeView.jinit_2 this jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (string? jp2)))
         ((lambda (_name _mappedName)
  (TransformInfoDomNode.jinit_2 this _name _mappedName)
    (let ()
      (let/ec jreturn
        (void)))) jp1 jp2)]
        [else
         ((lambda (_transformInfoInterface _mapping)
  (TransformInfoDomNode.jinit_2 this _transformInfoInterface _mapping)
    (let ()
      (let/ec jreturn
        (void)))) jp1 jp2)]))

(define (TransformInfoDomNodeView.jnew_2 jp1 jp2)
  (JR.clinitChain TransformInfoDomNode%)
  (define this (new TransformInfoDomNodeView% [jclass "TransformInfoDomNodeView"]))
  (TransformInfoDomNodeView.jinit_2 this jp1 jp2)
  this)

(define (TransformInfoDomNodeView.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_name)
  (TransformInfoDomNode.jinit_2 this _name JR.null)
    (let ()
      (let/ec jreturn
        (void)))) jp1)]
        [else
         ((lambda (_transformInfoInterface)
  (TransformInfoDomNode.jinit_1 this _transformInfoInterface)
    (let ()
      (let/ec jreturn
        (void)))) jp1)]))

(define (TransformInfoDomNodeView.jnew_1 jp1)
  (JR.clinitChain TransformInfoDomNode%)
  (define this (new TransformInfoDomNodeView% [jclass "TransformInfoDomNodeView"]))
  (TransformInfoDomNodeView.jinit_1 this jp1)
  this)



