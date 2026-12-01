NB. 831600

sod=:(+[:+/[:>:@I.0=]|~>:@i.@<.@-:)"0

upbnd =: (]{~[:{.{:@],~[:I.[<sod@]) NB. <target> upbnd <xs to try>  ==>  returns smallest x in list to have sod > target

NB. echo 'step'
NB. main =: 3 : 0
NB.    target =. 3600000
NB.    bound =. 1000000
NB.    step =. 1000
NB. 
NB.    while. step >: 1 do.
NB.      echo step
NB.      newbound =. target upbnd step * 1 + i. >. bound % step
NB.      bound =. bound <. newbound
NB.      step =. <. step * 0.5
NB. 
NB.      echo bound
NB.    end.
NB. )
NB. 
NB. main ''
NB. 
NB. exit 0
