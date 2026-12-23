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
;; package taghelpers

(require racket/class racket/lazy-require
  "../allbinary_java.rkt"
  "../java/util/HashMap.rkt"
  "../org/allbinary/logic/visual/transform/TransformInterface.rkt")
(lazy-require ["../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/visual/transform/TransformFactory.rkt" (TransformFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../org/allbinary/logic/visual/transform/TransformInterface.rkt"))

(define ViewHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "taghelpers.ViewHelper")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_componentInterface JR.null])
    (field [f_NO_TYPE 0])
    (define/public (jm_getTypeId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NO_TYPE this)))))
    (define/public (jm_view_0)
    (let ([_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to View: ")
            (if (not (JR.null? (JR.get-field f_componentInterface this)))
                (begin
                (set! _error (JR.concat _error (JR.str (JR.javaClass (JR.get-field f_componentInterface this))))))
                (begin
                (set! _error (JR.concat _error (JR.str "Unknown")))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (jreturn (JR.send (JR.get-field f_componentInterface this) jm_view_0))))))
    (define/public (jm_toXmlDoc_0)
    (let ([_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to View: ")
            (if (not (JR.null? (JR.get-field f_componentInterface this)))
                (begin
                (set! _error (JR.concat _error (JR.str (JR.javaClass (JR.get-field f_componentInterface this))))))
                (begin
                (set! _error (JR.concat _error (JR.str "Unknown")))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (raise (JR.newException "Exception" (JR.concat "Hmm: " (JR.str (JR.send (JR.send (JR.get-field f_componentInterface this) jm_getTransformDocumentInterface_0) jm_getDoc_0)))))))))
    (define/public (jm_getViewObject_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_componentInterface this)))))
    (define/public (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_componentInterface this) jm_getTransformInfoInterface_0)))))
    (define/public (jm_getTransformDocumentInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_setTransformDocumentInterface_1 _viewDocumentInterface)
    (let ()
      (let/ec jreturn
        (jreturn (void)))))))
(define (ViewHelper.jclassValue) ViewHelper%)
(JR.registerType "ViewHelper" ViewHelper%)

(define (ViewHelper.jinit_2 this _hashMap _pageContext)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    (set-field! f_NO_TYPE this 0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_componentInterface this (JR.send (TransformFactory.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) _hashMap _pageContext)))))
(define (ViewHelper.jnew_2 _hashMap _pageContext)
  (define this (new ViewHelper% [jclass "ViewHelper"]))
  (ViewHelper.jinit_2 this _hashMap _pageContext)
  this)



