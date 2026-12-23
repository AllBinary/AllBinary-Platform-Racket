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
;; package org.allbinary.logic.communication.smtp.configuration.user

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNodeNoThrow_2)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationData.rkt" (UserEmailEventsConfigurationData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationView.rkt" (UserEmailEventsConfigurationView.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./UserEmailConfiguration.rkt" (UserEmailConfiguration.jnew_0)])
(lazy-require ["./UserEmailConfigurationMapping.rkt" (UserEmailConfigurationMapping.jnew_1)])
(lazy-require ["./UserEmailConfigurationData.rkt" (UserEmailConfigurationData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define UserEmailConfigurationView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationView")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_userEmailConfigurationInterface JR.null])
    (define/public (jm_getEmailConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userEmailConfigurationInterface this)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_emailConfigurationMapping JR.null][_hashMap JR.null][_node JR.null][_userEmailConfigurationInterface JR.null][_userEmailEventsConfigurationInterface JR.null][_userEmailEventsConfigurationView JR.null])
      (let/ec jreturn
        (set! _emailConfigurationMapping (UserEmailConfigurationMapping.jnew_1 (JR.get-field f_userEmailConfigurationInterface this)))
        (set! _hashMap (JR.send _emailConfigurationMapping jm_toHashMap_0))
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (UserEmailConfigurationData.jstatic_NAME) _hashMap))
        (set! _userEmailConfigurationInterface (JR.send this jm_getEmailConfigurationInterface_0))
        (set! _userEmailEventsConfigurationInterface (JR.send _userEmailConfigurationInterface jm_getUserEmailEventsConfigurationInterface_0))
        (set! _userEmailEventsConfigurationView (UserEmailEventsConfigurationView.jnew_1 _userEmailEventsConfigurationInterface))
        (JR.send _node jm_appendChild_1 (JR.send _userEmailEventsConfigurationView jm_toXmlNode_1 _document))
        (jreturn _node))))))
(define (UserEmailConfigurationView.jclassValue) UserEmailConfigurationView%)
(JR.registerType "UserEmailConfigurationView" UserEmailConfigurationView%)

(define (UserEmailConfigurationView.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ([_childNodeList JR.null][_userEmailEventsConfigurationNode JR.null][_userEmailEventsConfigurationView JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.set-field! f_userEmailConfigurationInterface this (UserEmailConfiguration.jnew_0))
        (set! _childNodeList (JR.send _node jm_getChildNodes_0))
        (set! _userEmailEventsConfigurationNode (DomSearchHelper.jm_getNodeNoThrow_2 (UserEmailEventsConfigurationData.jstatic_NAME) _childNodeList))
        (set! _userEmailEventsConfigurationView (UserEmailEventsConfigurationView.jnew_1 _userEmailEventsConfigurationNode))
        (JR.send (JR.get-field f_userEmailConfigurationInterface this) jm_setUserEmailEventsConfigurationInterface_1 (JR.send _userEmailEventsConfigurationView jm_getUserEmailEventsConfigurationInterface_0))))) jp1)]
        [else
         ((lambda (_userEmailConfigurationInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userEmailConfigurationInterface this _userEmailConfigurationInterface)))) jp1)]))

(define (UserEmailConfigurationView.jnew_1 jp1)
  (define this (new UserEmailConfigurationView% [jclass "UserEmailConfigurationView"]))
  (UserEmailConfigurationView.jinit_1 this jp1)
  this)



