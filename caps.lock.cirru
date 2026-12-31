
{} (:schema-version |1)
  :modules $ {}
    |Respo/respo-router.calcit $ {} (:commit |9e2fb5d77f14a53e16d692b252623e1c62793690)
      :ref-kind :tag
      :reference |0.13.2
      :repository |Respo/respo-router.calcit
      :dependencies $ {} (|Respo/respo.calcit |0.24.0)
        |calcit-lang/js-ffi |0.2.59
    |Respo/respo-ui.calcit $ {} (:commit |90beee563e4846496c83730d7b54f24c786c60cd)
      :ref-kind :tag
      :reference |0.21.0
      :repository |Respo/respo-ui.calcit
      :dependencies $ {} (|Respo/respo-router.calcit |0.13.2)
        |Respo/respo.calcit |0.24.0
        |calcit-lang/js-ffi |0.2.59
    |Respo/respo.calcit $ {} (:commit |1c9f628c36e3462f3bff8544e7efe2cd8d8cb690)
      :ref-kind :tag
      :reference |0.24.0
      :repository |Respo/respo.calcit
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.59
    |WebGPU-Art/lagopus $ {} (:commit |22e85cf46d5dfc1b62255fc0e085d63065f91525)
      :ref-kind :tag
      :reference |0.5.36
      :repository |WebGPU-Art/lagopus
      :dependencies $ {} (|calcit-lang/js-ffi |0.2.52)
        |calcit-lang/quaternion |0.2.47
    |calcit-lang/js-ffi $ {} (:commit |b51b44bbd8c320181953c46af0f351b81ff14390)
      :ref-kind :tag
      :reference |0.2.59
      :repository |calcit-lang/js-ffi
      :dependencies $ {}
    |calcit-lang/quaternion $ {} (:commit |e7ac3053faa18f89cb58514d3ce6590d0ef1b9a1)
      :ref-kind :tag
      :reference |0.2.47
      :repository |calcit-lang/quaternion
      :dependencies $ {}
