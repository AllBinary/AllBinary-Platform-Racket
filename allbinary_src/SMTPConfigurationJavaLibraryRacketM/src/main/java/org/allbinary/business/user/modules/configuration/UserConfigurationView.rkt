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
;; package org.allbinary.business.user.modules.configuration

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/time/created/TimeCreatedView.rkt" (TimeCreatedView.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/business/time/modified/TimeLastModifiedView.rkt" (TimeLastModifiedView.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationData.rkt" (UserEmailConfigurationData.jstatic_NAME)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationView.rkt" (UserEmailConfigurationView.jnew_1)])
(lazy-require ["./UserConfiguration.rkt" (UserConfiguration.jnew_0)])
(lazy-require ["./UserConfigurationData.rkt" (UserConfigurationData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define UserConfigurationView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.modules.configuration.UserConfigurationView")
    (field [f_userConfigurationInterface JR.null])
    (define/public (jm_getUserConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userConfigurationInterface this)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_userEmailConfigurationView JR.null][_timeCreatedView JR.null][_timeLastModifiedView JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (UserConfigurationData.jstatic_NAME)))
        (set! _userEmailConfigurationView (UserEmailConfigurationView.jnew_1 (JR.send (JR.get-field f_userConfigurationInterface this) jm_getUserEmailConfigurationInterface_0)))
        (JR.send _node jm_appendChild_1 (JR.send _userEmailConfigurationView jm_toXmlNode_1 _document))
        (set! _timeCreatedView (TimeCreatedView.jnew_1 (JR.send (JR.get-field f_userConfigurationInterface this) jm_getTimeCreated_0)))
        (JR.send _node jm_appendChild_1 (JR.send _timeCreatedView jm_toXmlNode_1 _document))
        (set! _timeLastModifiedView (TimeLastModifiedView.jnew_1 (JR.send (JR.get-field f_userConfigurationInterface this) jm_getTimeLastModified_0)))
        (JR.send _node jm_appendChild_1 (JR.send _timeLastModifiedView jm_toXmlNode_1 _document))
        (jreturn _node))))))
(define (UserConfigurationView.jclassValue) UserConfigurationView%)
(JR.registerType "UserConfigurationView" UserConfigurationView%)

(define (UserConfigurationView.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
    
    (let ([_childNodeList JR.null][_emailConfigurationNode JR.null][_userEmailConfigurationView JR.null][_userEmailConfigurationInterface JR.null][_timeCreatedNode JR.null][_timeCreatedView JR.null][_timeLastModifiedNode JR.null][_timeLastModifiedView JR.null])
      (let/ec jreturn
        (JR.set-field! f_userConfigurationInterface this (UserConfiguration.jnew_0))
        (set! _childNodeList (JR.send _node jm_getChildNodes_0))
        (set! _emailConfigurationNode (DomSearchHelper.jm_getNode_2 (UserEmailConfigurationData.jstatic_NAME) _childNodeList))
        (set! _userEmailConfigurationView (UserEmailConfigurationView.jnew_1 _emailConfigurationNode))
        (set! _userEmailConfigurationInterface (JR.send _userEmailConfigurationView jm_getEmailConfigurationInterface_0))
        (JR.send (JR.get-field f_userConfigurationInterface this) jm_setUserEmailConfigurationInterface_1 _userEmailConfigurationInterface)
        (set! _timeCreatedNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0)) _childNodeList))
        (set! _timeCreatedView (TimeCreatedView.jnew_1 _timeCreatedNode))
        (JR.send (JR.get-field f_userConfigurationInterface this) jm_setTimeCreated_1 (JR.send _timeCreatedView jm_getTimeCreated_0))
        (set! _timeLastModifiedNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)) _childNodeList))
        (set! _timeLastModifiedView (TimeLastModifiedView.jnew_1 _timeLastModifiedNode))
        (JR.send (JR.get-field f_userConfigurationInterface this) jm_setTimeLastModified_1 (JR.send _timeLastModifiedView jm_getTimeLastModified_0))))) jp1)]
        [else
         ((lambda (_userConfigurationInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userConfigurationInterface this _userConfigurationInterface)))) jp1)]))

(define (UserConfigurationView.jnew_1 jp1)
  (define this (new UserConfigurationView% [jclass "UserConfigurationView"]))
  (UserConfigurationView.jinit_1 this jp1)
  this)



