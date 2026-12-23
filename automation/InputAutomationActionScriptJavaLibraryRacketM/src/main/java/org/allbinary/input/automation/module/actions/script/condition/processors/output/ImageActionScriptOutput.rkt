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
;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../../java/lang/Long.rkt"
  "../../../../../../../../../../java/lang/Boolean.rkt"
  "./BasicProfileActionScriptOutput.rkt"
  "./ImageActionScriptOutputInterface.rkt")
(lazy-require ["../../../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNodeWithValueNodes_3)])
(lazy-require ["../../../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./ImageTypes.rkt" (ImageTypes.jnew_1 ImageTypes.jnew_0)])
(lazy-require ["./ImageActionScriptOutputJPanel.rkt" (ImageActionScriptOutputJPanel.jnew_1)])
(lazy-require ["./ImageActionScriptOutputData.rkt" (ImageActionScriptOutputData.jstatic_TYPES ImageActionScriptOutputData.jstatic_DISPLAY ImageActionScriptOutputData.jstatic_SAVE ImageActionScriptOutputData.jstatic_NAME)])
(lazy-require ["./ImageActionScriptOutputProcessor.rkt" (ImageActionScriptOutputProcessor.jm_process_2)])
(provide (all-defined-out))
(provide (all-from-out "./BasicProfileActionScriptOutput.rkt"))
(provide (all-from-out "./ImageActionScriptOutputInterface.rkt"))

(define ImageActionScriptOutput%
  (class BasicProfileActionScriptOutput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput")
    (field [f_saved #f])
    (field [f_display #f])
    (field [f_imageTypes JR.null])
    (field [f_actionScriptOutputJPanel JR.null])
    (define/public (jm_getActionScriptOutputJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_actionScriptOutputJPanel this)))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (ImageActionScriptOutputData.jstatic_DISPLAY) (JR.boolean (JR.send this jm_isDisplay_0)))
        (JR.send _hashMap jm_put_2 (ImageActionScriptOutputData.jstatic_SAVE) (JR.boolean (JR.send this jm_isSaved_0)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "HashMap: " (JR.send _hashMap jm_toString_0)) this "toHashMap()")
        (jreturn _hashMap))))
    (define/override (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_newNode JR.null])
      (let/ec jreturn
        (set! _node (super jm_toXmlNode_1 _document))
        (set! _newNode (ModDomHelper.jm_createNodeWithValueNodes_3 _document (ImageActionScriptOutputData.jstatic_NAME) (JR.send this jm_toHashMap_0)))
        (JR.send _newNode jm_appendChild_1 (JR.send (JR.send this jm_getImageTypes_0) jm_toXmlNode_1 _document))
        (JR.send _node jm_appendChild_1 _newNode)
        (jreturn _node))))
    (define/override (jm_process_1 _frame)
    (let ()
      (let/ec jreturn
        (ImageActionScriptOutputProcessor.jm_process_2 this _frame))))
    (define/override (jm_showDialog_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_actionScriptOutputJPanel this) jm_getCapturedImageActionJDialog_0) jm_setVisible_1 #t))))
    (define/public (jm_isSaved_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_saved this)))))
    (define/public (jm_setSaved_1 _saved)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_saved this _saved))))
    (define/public (jm_isDisplay_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_display this)))))
    (define/public (jm_setDisplay_1 _display)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_display this _display))))
    (define/public (jm_future_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 " Is Save: ")
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isSaved_0))
        (JR.send _stringBuffer jm_append_1 " Is Display: ")
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isDisplay_0))
        (JR.send _stringBuffer jm_append_1 " ")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.send this jm_getImageTypes_0) jm_toString_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_log_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send this jm_future_toString_0) this "log"))))
    (define/public (jm_getImageTypes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageTypes this)))))
    (define/public (jm_setImageTypes_1 _imageTypes)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageTypes this _imageTypes))))))
(define (ImageActionScriptOutput.jclassValue) ImageActionScriptOutput%)
(JR.registerType "ImageActionScriptOutput" ImageActionScriptOutput%)

(JR.registerClass! ImageActionScriptOutput% BasicProfileActionScriptOutput% #f)

(define ImageActionScriptOutput.jcell_NAME 'jnone)
(define (ImageActionScriptOutput.jstatic_NAME)
  (when (eq? ImageActionScriptOutput.jcell_NAME 'jnone) (set! ImageActionScriptOutput.jcell_NAME "Captures"))
  ImageActionScriptOutput.jcell_NAME)
(define (ImageActionScriptOutput.jsetstatic_NAME value)
  (JR.clinitChain BasicProfileActionScriptOutput%) (set! ImageActionScriptOutput.jcell_NAME value))

(define (ImageActionScriptOutput.jinit_1 this _node)
  (BasicProfileActionScriptOutput.jinit_2 this (ImageActionScriptOutput.jstatic_NAME) _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_saved this #f)
    (set-field! f_display this #f)
    
    
    (let ([_actionNode JR.null][_nodeList JR.null][_childNode JR.null][_booleanString JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _actionNode (DomSearchHelper.jm_getNode_2 (ImageActionScriptOutputData.jstatic_NAME) (JR.send _node jm_getChildNodes_0)))
        (if (not (JR.null? _actionNode))
            (begin
            (set! _nodeList (JR.send _actionNode jm_getChildNodes_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                    (let/ec jcontinue
                (set! _childNode (JR.send _nodeList jm_item_1 _index))
                (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (ImageActionScriptOutputData.jstatic_SAVE)) 0)
                    (begin
                    (set! _booleanString (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send this jm_setSaved_1 _booleanString))
                    (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (ImageActionScriptOutputData.jstatic_DISPLAY)) 0)
                    (begin
                    (set! _booleanString (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send this jm_setSaved_1 _booleanString))
                    (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (ImageActionScriptOutputData.jstatic_TYPES)) 0)
                    (begin
                    (JR.send this jm_setImageTypes_1 (ImageTypes.jnew_1 _childNode)))
                    (begin
                    (raise (JR.newException "Exception" "Action Script Output Unknown Node")))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
            (begin
            (raise (JR.newException "Exception" "Action Script Output Node Null"))))
        (JR.send this jm_setAllowsChildren_1 #f)
        (JR.set-field! f_actionScriptOutputJPanel this (ImageActionScriptOutputJPanel.jnew_1 this)))))
(define (ImageActionScriptOutput.jnew_1 _node)
  (JR.clinitChain BasicProfileActionScriptOutput%)
  (define this (new ImageActionScriptOutput% [jclass "ImageActionScriptOutput"]))
  (ImageActionScriptOutput.jinit_1 this _node)
  this)

(define (ImageActionScriptOutput.jinit_0 this)
  (BasicProfileActionScriptOutput.jinit_1 this (ImageActionScriptOutput.jstatic_NAME))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_saved this #f)
    (set-field! f_display this #f)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setImageTypes_1 (ImageTypes.jnew_0))
        (JR.send this jm_setAllowsChildren_1 #f)
        (JR.set-field! f_actionScriptOutputJPanel this (ImageActionScriptOutputJPanel.jnew_1 this)))))
(define (ImageActionScriptOutput.jnew_0)
  (JR.clinitChain BasicProfileActionScriptOutput%)
  (define this (new ImageActionScriptOutput% [jclass "ImageActionScriptOutput"]))
  (ImageActionScriptOutput.jinit_0 this)
  this)



