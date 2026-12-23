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
;; package views.generic.user

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../org/allbinary/business/user/UserDomNode.rkt" (UserDomNode.jnew_1)])
(lazy-require ["../../../org/allbinary/business/user/UsersData.rkt" (UsersData.jstatic_NAME)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))
(provide (all-from-out "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define UsersView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.user.UsersView")
    (field [f_userVector JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_usersNode JR.null][_size JR.null][_userInterface JR.null][_node JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XSLLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (jreturn JR.null)))])
            (set! _usersNode (JR.send _document jm_createElement_1 (UsersData.jstatic_NAME)))
            (set! _size (JR.send (JR.get-field f_userVector this) jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _userInterface (JR.send (JR.get-field f_userVector this) jm_get_1 _index))
                (if (not (JR.null? _userInterface))
                    (begin
                    (set! _node (JR.send (UserDomNode.jnew_1 _userInterface) jm_toXmlNode_1 _document))
                    (JR.send _usersNode jm_appendChild_1 _node))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "UserHelper" this "toXmlNode"))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn _usersNode)))))
    (define/public (jm_addDomNodeInterfaces_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addDomNodeInterface_1 this))))
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (JR.send this jm_addDomNodeInterfaces_0)
            (jreturn (super jm_view_0))))))))
(define (UsersView.jclassValue) UsersView%)
(JR.registerType "UsersView" UsersView%)

(JR.registerClass! UsersView% HttpStoreComponentView% #f)

(define (UsersView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void))))
(define (UsersView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new UsersView% [jclass "UsersView"]))
  (UsersView.jinit_1 this _transformInfoInterface)
  this)



