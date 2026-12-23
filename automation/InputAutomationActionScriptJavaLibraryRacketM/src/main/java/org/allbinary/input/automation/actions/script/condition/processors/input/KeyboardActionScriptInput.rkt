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
;; package org.allbinary.input.automation.actions.script.condition.processors.input

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/awt/event/KeyEvent.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../../../java/lang/Long.rkt"
  "../../../../../../../../../java/lang/Boolean.rkt"
  "./BasicProfileActionScriptInput.rkt"
  "./KeyboardActionScriptInputInterface.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNodeWithValueNodes_3)])
(lazy-require ["../../../../../../../../../org/allbinary/input/KeySingletonFactory.rkt" (KeySingletonFactory.jm_getInstance_1 KeySingletonFactory.jm_getHashtable_0)])
(lazy-require ["../../../../../../../../../org/allbinary/input/KeyUtil.rkt" (KeyUtil.jm_isNormallyDisplayed_1)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["./KeyboardActionScriptInputJPanel.rkt" (KeyboardActionScriptInputJPanel.jnew_1)])
(lazy-require ["./KeyboardActionScriptInputData.rkt" (KeyboardActionScriptInputData.jstatic_KEY KeyboardActionScriptInputData.jstatic_DELAY_BETWEEN_KEYS KeyboardActionScriptInputData.jstatic_PRESS KeyboardActionScriptInputData.jstatic_RELEASE KeyboardActionScriptInputData.jstatic_NAME)])
(lazy-require ["./KeyboardInputAutomationProcessor.rkt" (KeyboardInputAutomationProcessor.jm_process_1)])
(provide (all-defined-out))
(provide (all-from-out "./BasicProfileActionScriptInput.rkt"))
(provide (all-from-out "./KeyboardActionScriptInputInterface.rkt"))

(define KeyboardActionScriptInput%
  (class BasicProfileActionScriptInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput")
    (field [f_keyArray JR.null])
    (field [f_keyboardActionScriptInputJPanel JR.null])
    (field [f_press #f])
    (field [f_release #f])
    (field [f_delayBetweenKeys 0])
    (define/public (jm_getDelayBetweenKeys_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_delayBetweenKeys this)))))
    (define/public (jm_setDelayBetweenKeys_1 _delayBetweenKeys)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_delayBetweenKeys this _delayBetweenKeys))))
    (define/public (jm_isPress_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_press this)))))
    (define/public (jm_setPress_1 _press)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_press this _press))))
    (define/public (jm_isRelease_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_release this)))))
    (define/public (jm_setRelease_1 _release)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_release this _release))))
    (define/public (jm_isNormal_0)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send this jm_isRelease_0) (JR.send this jm_isPress_0))))))
    (define/public (jm_setNormal_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setPress_1 #t)
        (JR.send this jm_setRelease_1 #t))))
    (define/public (jm_getKeyArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_keyArray this)))))
    (define/public (jm_setKeyArray_1 _keyArray)
    (let ()
      (let/ec jreturn
        (when (not (JR.null? _keyArray))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_START (CommonLabels.jm_getInstance_0)) (JR.str (JR.length _keyArray))) this "setKeyArray")))
        (JR.set-field! f_keyArray this _keyArray))))
    (define/override (jm_showDialog_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_keyboardActionScriptInputJPanel this) jm_getKeyActionJDialog_0) jm_setVisible_1 #t))))
    (define/public (jm_getText_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getText_1 (JR.send this jm_getKeyArray_0))))))
    (define/public (jm_setText_1 _text)
    (let ([_integerArray JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_START (CommonLabels.jm_getInstance_0)) _text) this "setText")
        (set! _integerArray (JR.send this jm_integerArrayValue_1 _text))
        (JR.send this jm_setKeyArray_1 _integerArray))))
    (define/public (jm_integerArrayValue_1 _text)
    (let ([_vector JR.null][_index JR.null][_aChar JR.null][_endIndex JR.null][_nextCharString JR.null][_integerArray JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_START (CommonLabels.jm_getInstance_0)) _text) this "integerArrayValue")
        (set! _vector (BasicArrayListD.jnew_0))
        (set! _index 0)
        (let/ec jbreak (let jloop () (when (< _index (string-length _text))
                (let/ec jcontinue
            (set! _aChar (JR.charAt _text _index))
            (when (= _aChar (char->integer #\&))
                (begin
                (when (eq? (JR.charAt _text (JR.i32 (+ _index 1))) (char->integer #\#))
                    (begin
                    (set! _endIndex (JR.indexOf _text (char->integer #\;) (JR.i32 (+ _index 1))))
                    (when (not (= _endIndex (JR.i32 (- 1))))
                        (begin
                        (set! _nextCharString (JR.substring _text (JR.i32 (+ _index 2)) _endIndex))
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.get-field f_NEXT (CommonLabels.jm_getInstance_0)) " Char String: ") _nextCharString) this "integerArrayValue")
                        (JR.send _vector jm_add_1 (Integer.jm_valueOf_1 (JR.substring _nextCharString _index (string-length _nextCharString))))
                        (set! _index (JR.i32 (+ (JR.i32 (+ _index (string-length _nextCharString))) 3)))
                        (jcontinue (void))))))))
            (JR.send _vector jm_add_1 (JR.send (KeySingletonFactory.jm_getHashtable_0) jm_get_1 (JR.charString _aChar)))
            (set! _index (JR.i32 (+ _index 1)))) (jloop))))
        (set! _integerArray (JR.send _vector jm_toArrayType_1 (JR.newArray JR.null (JR.send _vector jm_size_0))))
        (jreturn _integerArray))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null][_index JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.send this jm_getKeyArray_0)))
                (let/ec jcontinue
            (JR.send _hashMap jm_put_2 (JR.concat (KeyboardActionScriptInputData.jstatic_KEY) (JR.str _index)) (JR.str (vector-ref (JR.send this jm_getKeyArray_0) _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _hashMap jm_put_2 (KeyboardActionScriptInputData.jstatic_DELAY_BETWEEN_KEYS) (JR.str (JR.send this jm_getDelayBetweenKeys_0)))
        (JR.send _hashMap jm_put_2 (KeyboardActionScriptInputData.jstatic_PRESS) (JR.boolean (JR.send this jm_isPress_0)))
        (JR.send _hashMap jm_put_2 (KeyboardActionScriptInputData.jstatic_RELEASE) (JR.boolean (JR.send this jm_isRelease_0)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "HashMap: " (JR.send _hashMap jm_toString_0)) this "toHashMap()")
        (jreturn _hashMap))))
    (define/override (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (super jm_toXmlNode_1 _document))
        (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNodeWithValueNodes_3 _document (KeyboardActionScriptInputData.jstatic_NAME) (JR.send this jm_toHashMap_0)))
        (jreturn _node))))
    (define/override (jm_process_1 _frame)
    (let ()
      (let/ec jreturn
        (KeyboardInputAutomationProcessor.jm_process_1 this))))
    (define/public (jm_log_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send this jm_toString_0) this "log"))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (super jm_toString_0))
        (JR.send _stringBuffer jm_append_1 " Text: ")
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getText_0))
        (JR.send _stringBuffer jm_append_1 " isPress: ")
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isPress_0))
        (JR.send _stringBuffer jm_append_1 " isRelease: ")
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isRelease_0))
        (JR.send _stringBuffer jm_append_1 " Between Key Delay: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getDelayBetweenKeys_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (KeyboardActionScriptInput.jclassValue) KeyboardActionScriptInput%)
(JR.registerType "KeyboardActionScriptInput" KeyboardActionScriptInput%)

(JR.registerClass! KeyboardActionScriptInput% BasicProfileActionScriptInput% #f)

(define KeyboardActionScriptInput.jcell_NAME 'jnone)
(define (KeyboardActionScriptInput.jstatic_NAME)
  (when (eq? KeyboardActionScriptInput.jcell_NAME 'jnone) (set! KeyboardActionScriptInput.jcell_NAME "Keyboard"))
  KeyboardActionScriptInput.jcell_NAME)
(define (KeyboardActionScriptInput.jsetstatic_NAME value)
  (JR.clinitChain BasicProfileActionScriptInput%) (set! KeyboardActionScriptInput.jcell_NAME value))

(define (KeyboardActionScriptInput.jinit_1 this _node)
  (BasicProfileActionScriptInput.jinit_2 this (KeyboardActionScriptInput.jstatic_NAME) _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_keyArray this (vector (KeySingletonFactory.jm_getInstance_1 (KeyEvent.jstatic_VK_0))))
    
    
    
    
    (let ([_actionNode JR.null][_nodeList JR.null][_vector JR.null][_childNode JR.null][_value JR.null][_time JR.null][_keyString JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _actionNode (DomSearchHelper.jm_getNode_2 (KeyboardActionScriptInputData.jstatic_NAME) (JR.send _node jm_getChildNodes_0)))
        (if (not (JR.null? _actionNode))
            (begin
            (set! _nodeList (JR.send _actionNode jm_getChildNodes_0))
            (set! _vector (BasicArrayListD.jnew_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                    (let/ec jcontinue
                (set! _childNode (JR.send _nodeList jm_item_1 _index))
                (if (JR.send (JR.send _childNode jm_getNodeName_0) jm_startsWith_1 (KeyboardActionScriptInputData.jstatic_KEY))
                    (begin
                    (set! _keyString (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send _vector jm_add_1 (Integer.jm_valueOf_1 _keyString)))
                    (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (KeyboardActionScriptInputData.jstatic_DELAY_BETWEEN_KEYS)) 0)
                    (begin
                    (set! _time (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send this jm_setDelayBetweenKeys_1 (JR.valueCall (Integer.jm_valueOf_1 _time) 'jm_intValue_0)))
                    (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (KeyboardActionScriptInputData.jstatic_PRESS)) 0)
                    (begin
                    (set! _value (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send this jm_setPress_1 (Boolean.jm_valueOf_1 _value)))
                    (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (KeyboardActionScriptInputData.jstatic_RELEASE)) 0)
                    (begin
                    (set! _value (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                    (JR.send this jm_setRelease_1 (Boolean.jm_valueOf_1 _value)))
                    (begin
                    (raise (JR.newException "Exception" "Action Script Input Unknown Node"))))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send this jm_setKeyArray_1 (JR.send _vector jm_toArrayType_1 (JR.newArray JR.null (JR.send _vector jm_size_0)))))
            (begin
            (raise (JR.newException "Exception" "Action Script Input Node Null"))))
        (JR.send this jm_setAllowsChildren_1 #f)
        (when (and (not (JR.send this jm_isPress_0)) (not (JR.send this jm_isRelease_0)))
            (begin
            (JR.send this jm_setNormal_0)))
        (JR.set-field! f_keyboardActionScriptInputJPanel this (KeyboardActionScriptInputJPanel.jnew_1 this)))))
(define (KeyboardActionScriptInput.jnew_1 _node)
  (JR.clinitChain BasicProfileActionScriptInput%)
  (define this (new KeyboardActionScriptInput% [jclass "KeyboardActionScriptInput"]))
  (KeyboardActionScriptInput.jinit_1 this _node)
  this)

(define (KeyboardActionScriptInput.jinit_0 this)
  (BasicProfileActionScriptInput.jinit_1 this (KeyboardActionScriptInput.jstatic_NAME))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_keyArray this (vector (KeySingletonFactory.jm_getInstance_1 (KeyEvent.jstatic_VK_0))))
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (when (and (not (JR.send this jm_isPress_0)) (not (JR.send this jm_isRelease_0)))
            (begin
            (JR.send this jm_setNormal_0)))
        (JR.send this jm_setAllowsChildren_1 #f)
        (JR.send this jm_setTime_1 120)
        (JR.set-field! f_keyboardActionScriptInputJPanel this (KeyboardActionScriptInputJPanel.jnew_1 this)))))
(define (KeyboardActionScriptInput.jnew_0)
  (JR.clinitChain BasicProfileActionScriptInput%)
  (define this (new KeyboardActionScriptInput% [jclass "KeyboardActionScriptInput"]))
  (KeyboardActionScriptInput.jinit_0 this)
  this)

(define (KeyboardActionScriptInput.jm_getText_1 _integerArray)
  (JR.clinitChain BasicProfileActionScriptInput%)
    (let ([_index JR.null][_stringBuffer JR.null][_nextInteger JR.null])
      (let/ec jreturn
        (set! _index 0)
        (set! _stringBuffer (StringMaker.jnew_0))
        (let/ec jbreak (let jloop () (when (< _index (JR.length _integerArray))
                (let/ec jcontinue
            (set! _nextInteger (vector-ref _integerArray _index))
            (if (KeyUtil.jm_isNormallyDisplayed_1 _nextInteger)
                (begin
                (JR.send _stringBuffer jm_append_1 (KeyEvent.jm_getKeyText_1 _nextInteger)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "&#" (JR.str _nextInteger)) ";"))))
            (set! _index (JR.i32 (+ _index 1)))) (jloop))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))



