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
;; package views.compound

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./CompoundTransform.rkt" (CompoundTransform.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))

(define CompoundComponentView%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.compound.CompoundComponentView")
    (define/override (jm_view_0)
    (let ([_success JR.null][_result JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (set! _success (XmlDocumentHelper.jm_toString_1 (JR.send this jm_getDoc_0)))
            (set! _result (JR.send (CompoundTransform.jnew_1 (JR.send this jm_getTransformInfoInterface_0)) jm_translate_1 _success))
            (jreturn _result)))))))
(define (CompoundComponentView.jclassValue) CompoundComponentView%)
(JR.registerType "CompoundComponentView" CompoundComponentView%)

(JR.registerClass! CompoundComponentView% HttpStoreComponentView% #f)

(define (CompoundComponentView.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (CompoundComponentView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new CompoundComponentView% [jclass "CompoundComponentView"]))
  (CompoundComponentView.jinit_1 this _transformInfoInterface)
  this)



