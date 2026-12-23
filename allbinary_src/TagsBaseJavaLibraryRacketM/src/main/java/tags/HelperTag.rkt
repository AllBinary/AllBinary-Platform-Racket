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
;; package tags

(require racket/class racket/lazy-require
  "../allbinary_java.rkt"
  "./PropertiesTag.rkt")
(lazy-require ["../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./PropertiesTag.rkt"))

(define HelperTag%
  (class PropertiesTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.HelperTag")
    (field [f_tagHelperFactoryInterface JR.null])
    (field [f_anyType JR.null])
    (define/public (jm_setHelper_0)
    (let ()
      (let/ec jreturn
        (when (JR.null? (JR.get-field f_anyType this))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Creating TagHelper with: \n" (JR.toString (JR.send this jm_getPropertiesHashMap_0))) this "doStartTag")))
            (JR.set-field! f_anyType this (JR.send (JR.get-field f_tagHelperFactoryInterface this) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this))))))))
    (define/public (jm_getHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_anyType this)))))
    (define/override (jm_doEndTag_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Tag Ended" this "doEndTag")))
        (JR.set-field! f_anyType this JR.null)
        (jreturn (super jm_doEndTag_0)))))))
(define (HelperTag.jclassValue) HelperTag%)
(JR.registerType "HelperTag" HelperTag%)

(JR.registerClass! HelperTag% PropertiesTag% #f)

(define (HelperTag.jinit_1 this _tagHelperFactoryInterface)
  (PropertiesTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.set-field! f_tagHelperFactoryInterface this _tagHelperFactoryInterface))))
(define (HelperTag.jnew_1 _tagHelperFactoryInterface)
  (JR.clinitChain PropertiesTag%)
  (define this (new HelperTag% [jclass "HelperTag"]))
  (HelperTag.jinit_1 this _tagHelperFactoryInterface)
  this)



