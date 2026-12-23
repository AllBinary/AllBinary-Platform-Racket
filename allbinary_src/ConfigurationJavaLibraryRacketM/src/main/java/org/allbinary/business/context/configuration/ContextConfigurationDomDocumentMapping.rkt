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
;; package org.allbinary.business.context.configuration

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_0)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["./ContextConfigurationView.rkt" (ContextConfigurationView.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface.rkt"))

(define ContextConfigurationDomDocumentMapping%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping")
    (field [f_contextConfigurationInterface JR.null])
    (define/public (jm_toXmlDoc_0)
    (let ([_document JR.null][_node JR.null])
      (let/ec jreturn
        (set! _document (DomDocumentHelper.jm_create_0))
        (set! _node (JR.send (ContextConfigurationView.jnew_1 (JR.get-field f_contextConfigurationInterface this)) jm_toXmlNode_1 _document))
        (JR.send _document jm_appendChild_1 _node)
        (jreturn _document))))
    (define/public (jm_toDomDocumentString_0)
    (let ()
      (let/ec jreturn
        (jreturn (XmlDocumentHelper.jm_toString_1 (JR.send this jm_toXmlDoc_0))))))))
(define (ContextConfigurationDomDocumentMapping.jclassValue) ContextConfigurationDomDocumentMapping%)
(JR.registerType "ContextConfigurationDomDocumentMapping" ContextConfigurationDomDocumentMapping%)

(define (ContextConfigurationDomDocumentMapping.jinit_1 this _contextConfigurationInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_contextConfigurationInterface this _contextConfigurationInterface))))
(define (ContextConfigurationDomDocumentMapping.jnew_1 _contextConfigurationInterface)
  (define this (new ContextConfigurationDomDocumentMapping% [jclass "ContextConfigurationDomDocumentMapping"]))
  (ContextConfigurationDomDocumentMapping.jinit_1 this _contextConfigurationInterface)
  this)



