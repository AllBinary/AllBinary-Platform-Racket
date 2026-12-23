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
;; package org.allbinary.logic.communication.smtp.configuration.user.event

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_2)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./UserEmailEventConfigurationData.rkt" (UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH UserEmailEventConfigurationData.jstatic_NAME)])
(lazy-require ["./UserEmailEventConfiguration.rkt" (UserEmailEventConfiguration.jnew_1)])
(lazy-require ["./UserEmailEventConfigurationMapping.rkt" (UserEmailEventConfigurationMapping.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define UserEmailEventConfigurationView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationView")
    (field [f_userEmailEventConfigurationInterface JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_userEmailEventConfigurationMapping JR.null][_hashMap JR.null][_node JR.null])
      (let/ec jreturn
        (set! _userEmailEventConfigurationMapping (UserEmailEventConfigurationMapping.jnew_1 (JR.send this jm_getUserEmailEventConfigurationInterface_0)))
        (set! _hashMap (JR.send _userEmailEventConfigurationMapping jm_toHashMap_0))
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (UserEmailEventConfigurationData.jstatic_NAME) _hashMap))
        (jreturn _node))))
    (define/public (jm_getUserEmailEventConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userEmailEventConfigurationInterface this)))))
    (define/public (jm_setUserEmailEventConfigurationInterface_1 _userEmailEventConfigurationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userEmailEventConfigurationInterface this _userEmailEventConfigurationInterface))))))
(define (UserEmailEventConfigurationView.jclassValue) UserEmailEventConfigurationView%)
(JR.registerType "UserEmailEventConfigurationView" UserEmailEventConfigurationView%)

(define (UserEmailEventConfigurationView.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
    
    (let ([_childNodeList JR.null][_hashMap JR.null][_name JR.null][_eventListenerClassPath JR.null])
      (let/ec jreturn
        (set! _childNodeList (JR.send _node jm_getChildNodes_0))
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _name (DomNodeHelper.jm_getTextNodeValue_2 (UserEmailEventConfigurationData.jstatic_NAME) _childNodeList))
        (JR.send _hashMap jm_put_2 (UserEmailEventConfigurationData.jstatic_NAME) _name)
        (set! _eventListenerClassPath (DomNodeHelper.jm_getTextNodeValue_2 (UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH) _childNodeList))
        (JR.send _hashMap jm_put_2 (UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH) _eventListenerClassPath)
        (JR.send this jm_setUserEmailEventConfigurationInterface_1 (UserEmailEventConfiguration.jnew_1 _hashMap))))) jp1)]
        [else
         ((lambda (_userEmailEventConfigurationInterface)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setUserEmailEventConfigurationInterface_1 _userEmailEventConfigurationInterface)))) jp1)]))

(define (UserEmailEventConfigurationView.jnew_1 jp1)
  (define this (new UserEmailEventConfigurationView% [jclass "UserEmailEventConfigurationView"]))
  (UserEmailEventConfigurationView.jinit_1 this jp1)
  this)



