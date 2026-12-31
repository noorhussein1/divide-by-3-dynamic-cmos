[Transient Analysis]
{
   Npanes: 2
   {
      traces: 1 {524290,0,"V(x1:x)"}
      X: ('n',0,0,1e-08,1.3e-07)
      Y[0]: (' ',1,-0.3,0.3,3.3)
      Y[1]: ('_',0,1e+308,0,-1e+308)
      Volts: (' ',0,0,1,-0.3,0.3,3.3)
      Log: 0 0 0
      GridStyle: 1
      Text: "V" 2 (9e-08,2.45) ;WX=0.5u
      Text: "V" 3 (9e-08,2.16) ;WX=1u
      Text: "V" 4 (9e-08,1.87) ;WX=2u
      Text: "V" 5 (9e-08,1.58) ;WX=3u
      Text: "V" 6 (9e-08,1.29) ;WX=4u
      Text: "V" 7 (9e-08,1) ;WX=5u
      Text: "V" 8 (9e-08,0.71) ;WX=5.5u
      Text: "V" 9 (9e-08,0.42) ;WX=8u
   },
   {
      traces: 1 {524291,0,"V(y)"}
      X: ('n',0,0,1e-08,1.3e-07)
      Y[0]: (' ',1,-0.3,0.3,3.3)
      Y[1]: ('_',0,1e+308,0,-1e+308)
      Volts: (' ',0,0,1,-0.3,0.3,3.3)
      Log: 0 0 0
      GridStyle: 1
      Text: "V" 3 (9e-08,3) ;WX=0.5u
      Text: "V" 4 (9e-08,2.69) ;WX=1u
      Text: "V" 5 (9e-08,2.38) ;WX=2u
      Text: "V" 6 (9e-08,2.07) ;WX=3u
      Text: "V" 7 (9e-08,1.76) ;WX=4u
      Text: "V" 8 (9e-08,1.45) ;WX=5u
      Text: "V" 9 (9e-08,1.14) ;WX=5.5u
      Text: "V" 10 (9e-08,0.83) ;WX=8u
   }
}
