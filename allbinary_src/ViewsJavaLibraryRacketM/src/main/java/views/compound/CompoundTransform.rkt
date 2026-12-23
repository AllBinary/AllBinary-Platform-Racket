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
  "../../java/io/InputStream.rkt"
  "../../org/allbinary/logic/visual/transform/AbTransformer.rkt")
(lazy-require ["../../org/allbinary/data/tree/dom/StoreUriResolver.rkt" (StoreUriResolver.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../views/compound/objectConfig/CompoundContextTransformInfoObjectConfig.rkt" (CompoundContextTransformInfoObjectConfig.jnew_3)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../org/allbinary/logic/visual/transform/AbTransformer.rkt"))

(define CompoundTransform%
  (class AbTransformer%
    (super-new)
    (define/override (jm_getClass_0) "views.compound.CompoundTransform")
    (field [f_abeClientInformation JR.null])))
(define (CompoundTransform.jclassValue) CompoundTransform%)
(JR.registerType "CompoundTransform" CompoundTransform%)

(JR.registerClass! CompoundTransform% AbTransformer% #f)

(define (CompoundTransform.jinit_1 this _transformInfoInterface)
  (AbTransformer.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    (let ([_objectConfig JR.null][_templateInputStream JR.null])
      (let/ec jreturn
        (void)
        (JR.send this jm_setURIResolver_1 (StoreUriResolver.jnew_2 (JR.send this jm_getTransformInfoInterface_0) (JR.send this jm_getURIResolver_0)))
        (set! _objectConfig (CompoundContextTransformInfoObjectConfig.jnew_3 (JR.get-field f_abeClientInformation this) (JR.send this jm_getTransformInfoInterface_0) (JR.send (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getObjectConfigInterface_0) jm_toXmlDoc_0)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "\nObjectConfig: \n" (JR.send _objectConfig jm_toString_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (set! _templateInputStream (JR.send _objectConfig jm_createInputStream_0))
        (JR.send this jm_setInputStream_1 _templateInputStream))))
(define (CompoundTransform.jnew_1 _transformInfoInterface)
  (JR.clinitChain AbTransformer%)
  (define this (new CompoundTransform% [jclass "CompoundTransform"]))
  (CompoundTransform.jinit_1 this _transformInfoInterface)
  this)



