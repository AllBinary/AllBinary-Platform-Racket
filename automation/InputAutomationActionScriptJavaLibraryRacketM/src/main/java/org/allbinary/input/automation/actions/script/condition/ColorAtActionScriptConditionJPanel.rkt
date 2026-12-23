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
;; package org.allbinary.input.automation.actions.script.condition

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/awt/Dimension.rkt"
  "../../../../../../../java/awt/event/ActionEvent.rkt"
  "../../../../../../../java/awt/event/ActionListener.rkt"
  "../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../java/lang/Short.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define ColorAtActionScriptConditionJPanel%
  (class JPanel%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_colorAtActionScriptConditionInterface JR.null])
    (field [f_blueJLabel JR.null])
    (field [f_colorAtActionJButton JR.null])
    (field [f_colorAtActionJDialog JR.null])
    (field [f_colorAtXJTextField JR.null])
    (field [f_colorAtYJTextField JR.null])
    (field [f_colorRangeJLabel JR.null])
    (field [f_greenJLabel JR.null])
    (field [f_jLabel1 JR.null])
    (field [f_locationJLabel JR.null])
    (field [f_maxBlueJTextField JR.null])
    (field [f_maxGreenJTextField JR.null])
    (field [f_maxJLabel JR.null])
    (field [f_maxRedJTextField JR.null])
    (field [f_minBlueJTextField JR.null])
    (field [f_minGreenJTextField JR.null])
    (field [f_minJLabel JR.null])
    (field [f_minRedJTextField JR.null])
    (field [f_okJButton JR.null])
    (field [f_redJLabel JR.null])
    (field [f_titleJLabel JR.null])
    (field [f_xJLabel JR.null])
    (field [f_yJLabel JR.null])
    (define/public (jm_set_0)
    (let ([_colorRangeInterface JR.null])
      (let/ec jreturn
        (set! _colorRangeInterface (JR.send (JR.get-field f_colorAtActionScriptConditionInterface this) jm_getColorRangeInterface_0))
        (JR.send (JR.send this jm_getMinRedJTextField_0) jm_setText_1 (JR.str (JR.send _colorRangeInterface jm_getMinRed_0)))
        (JR.send (JR.send this jm_getMaxRedJTextField_0) jm_setText_1 (JR.str (JR.send _colorRangeInterface jm_getMaxRed_0)))
        (JR.send (JR.send this jm_getMinGreenJTextField_0) jm_setText_1 (JR.str (JR.send _colorRangeInterface jm_getMinGreen_0)))
        (JR.send (JR.send this jm_getMaxGreenJTextField_0) jm_setText_1 (JR.str (JR.send _colorRangeInterface jm_getMaxGreen_0)))
        (JR.send (JR.send this jm_getMinBlueJTextField_0) jm_setText_1 (JR.str (JR.send _colorRangeInterface jm_getMinBlue_0)))
        (JR.send (JR.send this jm_getMaxBlueJTextField_0) jm_setText_1 (JR.str (JR.send _colorRangeInterface jm_getMaxBlue_0)))
        (JR.send (JR.send this jm_getColorAtXJTextField_0) jm_setText_1 (JR.str (JR.get-field f_x (JR.send (JR.get-field f_colorAtActionScriptConditionInterface this) jm_getPoint_0))))
        (JR.send (JR.send this jm_getColorAtYJTextField_0) jm_setText_1 (JR.str (JR.get-field f_y (JR.send (JR.get-field f_colorAtActionScriptConditionInterface this) jm_getPoint_0))))
        (JR.send (JR.get-field f_colorAtActionScriptConditionInterface this) jm_log_0))))
    (define/public (jm_update_0)
    (let ([_colorRangeInterface JR.null][_xString JR.null][_yString JR.null])
      (let/ec jreturn
        (set! _colorRangeInterface (JR.send (JR.get-field f_colorAtActionScriptConditionInterface this) jm_getColorRangeInterface_0))
        (JR.send _colorRangeInterface jm_setMinRed_1 (JR.valueCall (Integer.jm_valueOf_1 (JR.send (JR.send this jm_getMinRedJTextField_0) jm_getText_0)) 'jm_intValue_0))
        (JR.send _colorRangeInterface jm_setMaxRed_1 (JR.valueCall (Integer.jm_valueOf_1 (JR.send (JR.send this jm_getMaxRedJTextField_0) jm_getText_0)) 'jm_intValue_0))
        (JR.send _colorRangeInterface jm_setMinGreen_1 (JR.valueCall (Integer.jm_valueOf_1 (JR.send (JR.send this jm_getMinGreenJTextField_0) jm_getText_0)) 'jm_intValue_0))
        (JR.send _colorRangeInterface jm_setMaxGreen_1 (JR.valueCall (Integer.jm_valueOf_1 (JR.send (JR.send this jm_getMaxGreenJTextField_0) jm_getText_0)) 'jm_intValue_0))
        (JR.send _colorRangeInterface jm_setMinBlue_1 (JR.valueCall (Integer.jm_valueOf_1 (JR.send (JR.send this jm_getMinBlueJTextField_0) jm_getText_0)) 'jm_intValue_0))
        (JR.send _colorRangeInterface jm_setMaxBlue_1 (JR.valueCall (Integer.jm_valueOf_1 (JR.send (JR.send this jm_getMaxBlueJTextField_0) jm_getText_0)) 'jm_intValue_0))
        (set! _xString (JR.send (JR.send this jm_getColorAtXJTextField_0) jm_getText_0))
        (when (and (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _xString)) (JR.send (StringValidationUtil.jm_getInstance_0) jm_isNumber_1 _xString))
            (begin
            (JR.set-field! f_x (JR.send (JR.get-field f_colorAtActionScriptConditionInterface this) jm_getPoint_0) (Integer.jm_parseInt_1 _xString))))
        (set! _yString (JR.send (JR.send this jm_getColorAtYJTextField_0) jm_getText_0))
        (when (and (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _yString)) (JR.send (StringValidationUtil.jm_getInstance_0) jm_isNumber_1 _yString))
            (begin
            (JR.set-field! f_y (JR.send (JR.get-field f_colorAtActionScriptConditionInterface this) jm_getPoint_0) (Integer.jm_parseInt_1 _xString))))
        (JR.send (JR.get-field f_colorAtActionScriptConditionInterface this) jm_log_0))))
    (define/public (jm_getColorAtXJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_colorAtXJTextField this)))))
    (define/public (jm_setColorAtXJTextField_1 _colorAtXJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_colorAtXJTextField this _colorAtXJTextField))))
    (define/public (jm_getColorAtYJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_colorAtYJTextField this)))))
    (define/public (jm_setColorAtYJTextField_1 _colorAtYJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_colorAtYJTextField this _colorAtYJTextField))))
    (define/public (jm_getMaxBlueJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxBlueJTextField this)))))
    (define/public (jm_setMaxBlueJTextField_1 _maxBlueJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxBlueJTextField this _maxBlueJTextField))))
    (define/public (jm_getMaxGreenJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxGreenJTextField this)))))
    (define/public (jm_setMaxGreenJTextField_1 _maxGreenJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxGreenJTextField this _maxGreenJTextField))))
    (define/public (jm_getMaxRedJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxRedJTextField this)))))
    (define/public (jm_setMaxRedJTextField_1 _maxRedJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxRedJTextField this _maxRedJTextField))))
    (define/public (jm_getMinBlueJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_minBlueJTextField this)))))
    (define/public (jm_setMinBlueJTextField_1 _minBlueJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_minBlueJTextField this _minBlueJTextField))))
    (define/public (jm_getMinGreenJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_minGreenJTextField this)))))
    (define/public (jm_setMinGreenJTextField_1 _minGreenJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_minGreenJTextField this _minGreenJTextField))))
    (define/public (jm_getMinRedJTextField_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_minRedJTextField this)))))
    (define/public (jm_setMinRedJTextField_1 _minRedJTextField)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_minRedJTextField this _minRedJTextField))))
    (define/public (jm_getYJLabel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_yJLabel this)))))
    (define/public (jm_setYJLabel_1 _yJLabel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_yJLabel this _yJLabel))))
    (define/public (jm_getColorAtActionJDialog_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_colorAtActionJDialog this)))))
    (define/public (jm_setColorAtActionJDialog_1 _colorAtActionJDialog)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_colorAtActionJDialog this _colorAtActionJDialog))))
    (define/public (jm_initComponents_0)
    (let ([_colorAtActionJDialogLayout JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_colorAtActionJDialog this (JDialog.jnew_0))
        (JR.set-field! f_titleJLabel this (JLabel.jnew_0))
        (JR.set-field! f_locationJLabel this (JLabel.jnew_0))
        (JR.set-field! f_colorAtXJTextField this (JTextField.jnew_0))
        (JR.set-field! f_xJLabel this (JLabel.jnew_0))
        (JR.set-field! f_yJLabel this (JLabel.jnew_0))
        (JR.set-field! f_colorAtYJTextField this (JTextField.jnew_0))
        (JR.set-field! f_colorRangeJLabel this (JLabel.jnew_0))
        (JR.set-field! f_redJLabel this (JLabel.jnew_0))
        (JR.set-field! f_minJLabel this (JLabel.jnew_0))
        (JR.set-field! f_maxJLabel this (JLabel.jnew_0))
        (JR.set-field! f_greenJLabel this (JLabel.jnew_0))
        (JR.set-field! f_blueJLabel this (JLabel.jnew_0))
        (JR.set-field! f_minRedJTextField this (JTextField.jnew_0))
        (JR.set-field! f_maxRedJTextField this (JTextField.jnew_0))
        (JR.set-field! f_maxGreenJTextField this (JTextField.jnew_0))
        (JR.set-field! f_minBlueJTextField this (JTextField.jnew_0))
        (JR.set-field! f_maxBlueJTextField this (JTextField.jnew_0))
        (JR.set-field! f_okJButton this (JButton.jnew_0))
        (JR.set-field! f_minGreenJTextField this (JTextField.jnew_0))
        (JR.set-field! f_colorAtActionJButton this (JButton.jnew_0))
        (JR.set-field! f_jLabel1 this (JLabel.jnew_0))
        (JR.send (JR.get-field f_colorAtActionJDialog this) jm_setMinimumSize_1 (Dimension.jnew_2 350 250))
        (JR.send (JR.get-field f_titleJLabel this) jm_setText_1 "              Color At Action Options            ")
        (JR.send (JR.get-field f_locationJLabel this) jm_setText_1 "Location:")
        (JR.send (JR.get-field f_xJLabel this) jm_setText_1 "X:")
        (JR.send (JR.get-field f_yJLabel this) jm_setText_1 "Y:")
        (JR.send (JR.get-field f_colorRangeJLabel this) jm_setText_1 "Color Range")
        (JR.send (JR.get-field f_redJLabel this) jm_setText_1 "Red:")
        (JR.send (JR.get-field f_minJLabel this) jm_setText_1 "Minimum")
        (JR.send (JR.get-field f_maxJLabel this) jm_setText_1 "Maximum")
        (JR.send (JR.get-field f_greenJLabel this) jm_setText_1 "Green:")
        (JR.send (JR.get-field f_blueJLabel this) jm_setText_1 "Blue:")
        (JR.send (JR.get-field f_okJButton this) jm_setText_1 "OK")
        (JR.send (JR.get-field f_okJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_okJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (set! _colorAtActionJDialogLayout (GroupLayout.jnew_1 (JR.send (JR.get-field f_colorAtActionJDialog this) jm_getContentPane_0)))
        (JR.send (JR.send (JR.get-field f_colorAtActionJDialog this) jm_getContentPane_0) jm_setLayout_1 _colorAtActionJDialogLayout)
        (JR.send _colorAtActionJDialogLayout jm_setHorizontalGroup_1 (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addGroup_1 (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_okJButton this)) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_2 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) #f) jm_addGroup_1 (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createSequentialGroup_0) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_blueJLabel this)) jm_addComponent_1 (JR.get-field f_greenJLabel this)) jm_addComponent_1 (JR.get-field f_redJLabel this)) jm_addComponent_1 (JR.get-field f_colorRangeJLabel this))) jm_addGap_3 29 29 29)) jm_addGroup_2 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_locationJLabel this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_addComponent_1 (JR.get-field f_xJLabel this)) jm_addGap_3 18 18 18))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_minBlueJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 40 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_minGreenJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 40 (Short.jstatic_MAX_VALUE)) jm_addComponent_5 (JR.get-field f_minJLabel this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_minRedJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 40 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.get-field f_colorAtXJTextField this) (GroupLayout.jstatic_DEFAULT_SIZE) 40 (Short.jstatic_MAX_VALUE))) jm_addGap_3 16 16 16))) jm_addGap_3 6 6 6) jm_addComponent_1 (JR.get-field f_yJLabel this)) jm_addGap_3 24 24 24) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment))) jm_addComponent_5 (JR.get-field f_maxJLabel this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) jm_addGroup_2 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 1 1 1) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_2 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) #f) jm_addComponent_2 (JR.get-field f_maxBlueJTextField this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment))) jm_addComponent_5 (JR.get-field f_maxRedJTextField this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 43 (Short.jstatic_MAX_VALUE)) jm_addComponent_5 (JR.get-field f_maxGreenJTextField this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_PREFERRED_SIZE) 43 (GroupLayout.jstatic_PREFERRED_SIZE)))) jm_addComponent_5 (JR.get-field f_colorAtYJTextField this) (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 44 (Short.jstatic_MAX_VALUE))) jm_addGap_3 22 22 22)) jm_addGroup_2 (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_titleJLabel this)) jm_addGap_3 33 33 33)))))
        (JR.send _colorAtActionJDialogLayout jm_setVerticalGroup_1 (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addComponent_1 (JR.get-field f_titleJLabel this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 15 15 15) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_xJLabel this)) jm_addComponent_1 (JR.get-field f_locationJLabel this)) jm_addComponent_4 (JR.get-field f_colorAtXJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_yJLabel this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_minJLabel this)) jm_addComponent_1 (JR.get-field f_colorRangeJLabel this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_4 (JR.get-field f_minRedJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addComponent_1 (JR.get-field f_redJLabel this))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_greenJLabel this)) jm_addComponent_4 (JR.get-field f_minGreenJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addGroup_1 (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_blueJLabel this)) jm_addComponent_4 (JR.get-field f_minBlueJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) 17 (Short.jstatic_MAX_VALUE)) jm_addComponent_1 (JR.get-field f_okJButton this))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _colorAtActionJDialogLayout jm_createSequentialGroup_0) jm_addGap_3 14 14 14) jm_addComponent_4 (JR.get-field f_colorAtYJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_1 (JR.get-field f_maxJLabel this)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_maxRedJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_maxGreenJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addPreferredGap_1 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement))) jm_addComponent_4 (JR.get-field f_maxBlueJTextField this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))) jm_addContainerGap_0)))
        (JR.send this jm_setPreferredSize_1 (Dimension.jnew_2 100 0))
        (JR.send (JR.get-field f_colorAtActionJButton this) jm_setText_1 "Edit")
        (JR.send (JR.get-field f_colorAtActionJButton this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_colorAtActionJButtonActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_jLabel1 this) jm_setText_1 "Color At:")
        (set! _layout (GroupLayout.jnew_1 this))
        (JR.send this jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _layout jm_createSequentialGroup_0) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addPreferredGap_3 (JR.get-field f_RELATED (LayoutStyle.jstatic_ComponentPlacement)) 15 (Short.jstatic_MAX_VALUE)) jm_addComponent_1 (JR.get-field f_colorAtActionJButton this))))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_BASELINE (GroupLayout.jstatic_Alignment))) jm_addComponent_1 (JR.get-field f_jLabel1 this)) jm_addComponent_1 (JR.get-field f_colorAtActionJButton this)))))))
    (define/public (jm_okJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send this jm_update_0)
        (JR.send (JR.send this jm_getColorAtActionJDialog_0) jm_setVisible_1 #f))))
    (define/public (jm_colorAtActionJButtonActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getColorAtActionJDialog_0) jm_setVisible_1 #t))))))
(define (ColorAtActionScriptConditionJPanel.jclassValue) ColorAtActionScriptConditionJPanel%)
(JR.registerType "ColorAtActionScriptConditionJPanel" ColorAtActionScriptConditionJPanel%)

(define (ColorAtActionScriptConditionJPanel.jinit_1 this _colorAtActionScriptConditionInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send this jm_initComponents_0)
        (JR.set-field! f_colorAtActionScriptConditionInterface this _colorAtActionScriptConditionInterface)
        (JR.send this jm_set_0))))
(define (ColorAtActionScriptConditionJPanel.jnew_1 _colorAtActionScriptConditionInterface)
  (define this (new ColorAtActionScriptConditionJPanel% [jclass "ColorAtActionScriptConditionJPanel"]))
  (ColorAtActionScriptConditionJPanel.jinit_1 this _colorAtActionScriptConditionInterface)
  this)



