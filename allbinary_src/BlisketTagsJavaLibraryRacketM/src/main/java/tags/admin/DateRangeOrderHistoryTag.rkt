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
;; package tags.admin

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../tags/StoreValidationTransformTag.rkt")
(lazy-require ["../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_VIEW)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../tags/StoreValidationTransformTag.rkt"))

(define DateRangeOrderHistoryTag%
  (class StoreValidationTransformTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.admin.DateRangeOrderHistoryTag")
    (field [f_status JR.null])
    (define/public (jm_setStatus_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_status this _value))))
    (define/override (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Tag Start" this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (JR.send this jm_setName_1 "Range Order History View")
            (JR.send this jm_setObjectFile_1 "views.admin.orderhistory.DateRangeOrderHistoryView")
            (when (not (JR.null? (JR.send this jm_getCommand_0)))
                (begin
                (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_VIEW)) 0)
                    (begin
                    (void))
                    (begin
                    (raise (JR.newException "Exception" (JR.concat "No Such View Command: " (JR.str (JR.send this jm_getCommand_0)))))))
                (jreturn (super jm_doStartTag_0))))
            (raise (JR.newException "Exception" "Command Null"))))))))
(define (DateRangeOrderHistoryTag.jclassValue) DateRangeOrderHistoryTag%)
(JR.registerType "DateRangeOrderHistoryTag" DateRangeOrderHistoryTag%)

(JR.registerClass! DateRangeOrderHistoryTag% StoreValidationTransformTag% #f)

(define (DateRangeOrderHistoryTag.jinit_0 this)
  (StoreValidationTransformTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void))))
(define (DateRangeOrderHistoryTag.jnew_0)
  (JR.clinitChain StoreValidationTransformTag%)
  (define this (new DateRangeOrderHistoryTag% [jclass "DateRangeOrderHistoryTag"]))
  (DateRangeOrderHistoryTag.jinit_0 this)
  this)



