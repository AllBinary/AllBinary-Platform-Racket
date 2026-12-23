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
  "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationData.rkt" (EmailServerConfigurationData.jstatic_NAME)])
(lazy-require ["../../../../../org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationView.rkt" (EmailServerConfigurationView.jnew_1)])
(lazy-require ["./ContextConfiguration.rkt" (ContextConfiguration.jnew_0)])
(lazy-require ["./ContextConfigurationData.rkt" (ContextConfigurationData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define ContextConfigurationView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.configuration.ContextConfigurationView")
    (field [f_contextConfigurationInterface JR.null])
    (define/public (jm_getContextConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_contextConfigurationInterface this)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_emailServerConfigurationView JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (JR.get-field f_NAME (ContextConfigurationData.jm_getInstance_0))))
        (set! _emailServerConfigurationView (EmailServerConfigurationView.jnew_1 (JR.send (JR.send this jm_getContextConfigurationInterface_0) jm_getEmailServerConfigurationInterface_0)))
        (JR.send _node jm_appendChild_1 (JR.send _emailServerConfigurationView jm_toXmlNode_1 _document))
        (jreturn _node))))))
(define (ContextConfigurationView.jclassValue) ContextConfigurationView%)
(JR.registerType "ContextConfigurationView" ContextConfigurationView%)

(define (ContextConfigurationView.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
    
    (let ([_childNodeList JR.null][_emailConfigurationNode JR.null][_emailServerConfigurationView JR.null])
      (let/ec jreturn
        (set! _childNodeList (JR.send _node jm_getChildNodes_0))
        (JR.set-field! f_contextConfigurationInterface this (ContextConfiguration.jnew_0))
        (set! _emailConfigurationNode (DomSearchHelper.jm_getNode_2 (EmailServerConfigurationData.jstatic_NAME) _childNodeList))
        (set! _emailServerConfigurationView (EmailServerConfigurationView.jnew_1 _emailConfigurationNode))
        (JR.send (JR.get-field f_contextConfigurationInterface this) jm_setEmailServerConfigurationInterface_1 (JR.send _emailServerConfigurationView jm_getEmailConfigurationInterface_0))))) jp1)]
        [else
         ((lambda (_contextConfigurationInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_contextConfigurationInterface this _contextConfigurationInterface)))) jp1)]))

(define (ContextConfigurationView.jnew_1 jp1)
  (define this (new ContextConfigurationView% [jclass "ContextConfigurationView"]))
  (ContextConfigurationView.jinit_1 this jp1)
  this)



