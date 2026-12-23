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
;; package org.allbinary.logic.communication.smtp.configuration.server

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_2)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNodeWithValueNodes_3)])
(lazy-require ["./EmailServerConfigurationData.rkt" (EmailServerConfigurationData.jstatic_SERVER EmailServerConfigurationData.jstatic_ACCOUNT EmailServerConfigurationData.jstatic_PASSWORD EmailServerConfigurationData.jstatic_NAME)])
(lazy-require ["./EmailServerConfiguration.rkt" (EmailServerConfiguration.jnew_3)])
(lazy-require ["./EmailServerConfigurationMapping.rkt" (EmailServerConfigurationMapping.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define EmailServerConfigurationView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationView")
    (field [f_emailServerConfigurationInterface JR.null])
    (define/public (jm_getEmailConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_emailServerConfigurationInterface this)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_emailConfigurationMapping JR.null][_hashMap JR.null][_node JR.null])
      (let/ec jreturn
        (set! _emailConfigurationMapping (EmailServerConfigurationMapping.jnew_1 (JR.get-field f_emailServerConfigurationInterface this)))
        (set! _hashMap (JR.send _emailConfigurationMapping jm_toHashMap_0))
        (set! _node (ModDomHelper.jm_createNodeWithValueNodes_3 _document (EmailServerConfigurationData.jstatic_NAME) _hashMap))
        (jreturn _node))))))
(define (EmailServerConfigurationView.jclassValue) EmailServerConfigurationView%)
(JR.registerType "EmailServerConfigurationView" EmailServerConfigurationView%)

(define (EmailServerConfigurationView.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
    
    (let ([_childNodeList JR.null][_server JR.null][_accountName JR.null][_password JR.null])
      (let/ec jreturn
        (set! _childNodeList (JR.send _node jm_getChildNodes_0))
        (set! _server (DomNodeHelper.jm_getTextNodeValue_2 (EmailServerConfigurationData.jstatic_SERVER) _childNodeList))
        (set! _accountName (DomNodeHelper.jm_getTextNodeValue_2 (EmailServerConfigurationData.jstatic_ACCOUNT) _childNodeList))
        (set! _password (DomNodeHelper.jm_getTextNodeValue_2 (EmailServerConfigurationData.jstatic_PASSWORD) _childNodeList))
        (JR.set-field! f_emailServerConfigurationInterface this (EmailServerConfiguration.jnew_3 _accountName _password _server))))) jp1)]
        [else
         ((lambda (_emailServerConfigurationInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_emailServerConfigurationInterface this _emailServerConfigurationInterface)))) jp1)]))

(define (EmailServerConfigurationView.jnew_1 jp1)
  (define this (new EmailServerConfigurationView% [jclass "EmailServerConfigurationView"]))
  (EmailServerConfigurationView.jinit_1 this jp1)
  this)



