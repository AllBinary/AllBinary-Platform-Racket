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
;; package views.generic.address

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../org/allbinary/business/user/address/StreetAddressData.rkt" (StreetAddressData.jstatic_STATES StreetAddressData.jstatic_STATE)])
(lazy-require ["../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/LineReader.rkt" (LineReader.jnew_1)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define StatesView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.address.StatesView")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_statesFile JR.null][_lineReader JR.null][_option JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (jreturn JR.null)))])
            (set! _node (JR.send _document jm_createElement_1 (StreetAddressData.jstatic_STATES)))
            (set! _statesFile (JR.concat (JR.concat (URLGLOBALS.jm_getMainPath_0) (JR.get-field f_LINEDATAPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0))) "states.txt"))
            (set! _lineReader (LineReader.jnew_1 _statesFile))
            (let/ec jbreak (let jloop () (when (JR.send _lineReader jm_hasNext_0)
                    (let/ec jcontinue
                (set! _option (JR.send _lineReader jm_next_0))
                (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (StreetAddressData.jstatic_STATE) _option))) (jloop))))
            (jreturn _node)))))))
(define (StatesView.jclassValue) StatesView%)
(JR.registerType "StatesView" StatesView%)

(define (StatesView.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (StatesView.jnew_0)
  (define this (new StatesView% [jclass "StatesView"]))
  (StatesView.jinit_0 this)
  this)



