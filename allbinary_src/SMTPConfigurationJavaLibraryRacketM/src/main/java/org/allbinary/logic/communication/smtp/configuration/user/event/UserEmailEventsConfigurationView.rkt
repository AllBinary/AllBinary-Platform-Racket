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
  "../../../../../../../../java/util/Set.rkt"
  "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getAllNodesNoThrow_2)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./UserEmailEventsConfiguration.rkt" (UserEmailEventsConfiguration.jnew_0)])
(lazy-require ["./UserEmailEventConfigurationData.rkt" (UserEmailEventConfigurationData.jstatic_NAME)])
(lazy-require ["./UserEmailEventConfigurationView.rkt" (UserEmailEventConfigurationView.jnew_1)])
(lazy-require ["./UserEmailEventsConfigurationMapping.rkt" (UserEmailEventsConfigurationMapping.jnew_1)])
(lazy-require ["./UserEmailEventsConfigurationData.rkt" (UserEmailEventsConfigurationData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define UserEmailEventsConfigurationView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_userEmailEventsConfigurationInterface JR.null])
    (define/public (jm_getUserEmailEventsConfigurationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userEmailEventsConfigurationInterface this)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_userEmailConfigurationMapping JR.null][_node JR.null][_emailEventHashMap JR.null][_set JR.null][_eventNameArray JR.null][_size JR.null][_eventName JR.null][_userEmailEventsConfigurationInterface JR.null][_userEmailEventConfigurationView JR.null][_index JR.null])
      (let/ec jreturn
        (set! _userEmailConfigurationMapping (UserEmailEventsConfigurationMapping.jnew_1 (JR.get-field f_userEmailEventsConfigurationInterface this)))
        (set! _node (JR.send _document jm_createElement_1 (UserEmailEventsConfigurationData.jstatic_NAME)))
        (set! _emailEventHashMap (JR.send (JR.send this jm_getUserEmailEventsConfigurationInterface_0) jm_getEventConfigurationHashMap_0))
        (set! _set (JR.send _emailEventHashMap jm_keySet_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Number Of Email Events Specified in file: " (JR.str (JR.send _set jm_size_0))) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (set! _eventNameArray (JR.send _set jm_toArray_0))
        (set! _size (JR.length _eventNameArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _eventName (vector-ref _eventNameArray _index))
            (set! _userEmailEventsConfigurationInterface (JR.send _emailEventHashMap jm_get_1 _eventName))
            (set! _userEmailEventConfigurationView (UserEmailEventConfigurationView.jnew_1 _userEmailEventsConfigurationInterface))
            (JR.send _node jm_appendChild_1 (JR.send _userEmailEventConfigurationView jm_toXmlNode_1 _document)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node))))))
(define (UserEmailEventsConfigurationView.jclassValue) UserEmailEventsConfigurationView%)
(JR.registerType "UserEmailEventsConfigurationView" UserEmailEventsConfigurationView%)

(define (UserEmailEventsConfigurationView.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ([_childNodeList JR.null][_emailEventConfigurationNodeVector JR.null][_size JR.null][_userEmailConfigurationNode JR.null][_userEmailEventConfigurationView JR.null][_index JR.null])
      (let/ec jreturn
        (JR.set-field! f_userEmailEventsConfigurationInterface this (UserEmailEventsConfiguration.jnew_0))
        (set! _childNodeList (JR.send _node jm_getChildNodes_0))
        (set! _emailEventConfigurationNodeVector (DomSearchHelper.jm_getAllNodesNoThrow_2 (UserEmailEventConfigurationData.jstatic_NAME) _childNodeList))
        (set! _size (JR.send _emailEventConfigurationNodeVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _userEmailConfigurationNode (JR.send _emailEventConfigurationNodeVector jm_get_1 _index))
            (set! _userEmailEventConfigurationView (UserEmailEventConfigurationView.jnew_1 _userEmailConfigurationNode))
            (JR.send (JR.get-field f_userEmailEventsConfigurationInterface this) jm_addUserEmailEventConfiguration_1 (JR.send _userEmailEventConfigurationView jm_getUserEmailEventConfigurationInterface_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))))) jp1)]
        [else
         ((lambda (_userEmailEventsConfigurationInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userEmailEventsConfigurationInterface this _userEmailEventsConfigurationInterface)))) jp1)]))

(define (UserEmailEventsConfigurationView.jnew_1 jp1)
  (define this (new UserEmailEventsConfigurationView% [jclass "UserEmailEventsConfigurationView"]))
  (UserEmailEventsConfigurationView.jinit_1 this jp1)
  this)



