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
;; package admin.tags

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "../../tags/CustomTagSupport.rkt")
(lazy-require ["../../admin/taghelpers/MultipartRequestParamForwardHelper.rkt" (MultipartRequestParamForwardHelper.jnew_5)])
(lazy-require ["../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["./ParentInventoryTagHelper.rkt" (ParentInventoryTagHelper.jm_getInstance_0)])
(lazy-require ["./AbTagData.rkt" (AbTagData.jstatic_PARENT)])
(provide (all-defined-out))
(provide (all-from-out "../../tags/CustomTagSupport.rkt"))

(define MultipartRequestParamForwardTag%
  (class CustomTagSupport%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.MultipartRequestParamForwardTag")
    (field [f_page JR.null])
    (field [f_command JR.null])
    (field [f_paramVector JR.null])
    (define/public (jm_setPage_1 _page)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_page this _page))))
    (define/public (jm_setCommand_1 _command)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_command this _command))))
    (define/public (jm_setParamVector_1 _paramVector)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_paramVector this _paramVector))))
    (define/public (jm_doStartTag_0)
    (let ([_parentTag JR.null][_hashMap JR.null][_multipartRequestParamForwardHelper JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (Tag.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (Tag.jstatic_SKIP_BODY))))])
            (set! _parentTag (JR.send this jm_getParent_0))
            (JR.send (ParentInventoryTagHelper.jm_getInstance_0) jm_isValid_2 this _parentTag)
            (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _hashMap jm_put_2 (AbTagData.jstatic_PARENT) _parentTag)
            (set! _multipartRequestParamForwardHelper (MultipartRequestParamForwardHelper.jnew_5 _parentTag (JR.get-field f_page this) (JR.get-field f_command this) (JR.get-field f_paramVector this) (JR.get-field f_pageContext this)))
            (JR.send _multipartRequestParamForwardHelper jm_forward_0)
            (jreturn (Tag.jstatic_SKIP_BODY))))))))
(define (MultipartRequestParamForwardTag.jclassValue) MultipartRequestParamForwardTag%)
(JR.registerType "MultipartRequestParamForwardTag" MultipartRequestParamForwardTag%)

(JR.registerClass! MultipartRequestParamForwardTag% CustomTagSupport% #f)

(define (MultipartRequestParamForwardTag.jinit_0 this)
  (CustomTagSupport.jinit_0 this)
    
    
    
  (void))
(define (MultipartRequestParamForwardTag.jnew_0)
  (JR.clinitChain CustomTagSupport%)
  (define this (new MultipartRequestParamForwardTag% [jclass "MultipartRequestParamForwardTag"]))
  (MultipartRequestParamForwardTag.jinit_0 this)
  this)



